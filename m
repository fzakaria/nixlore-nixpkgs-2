From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uvloop: disable test_write_to_closed_transport test on 3.8+
Date: Sun, 16 Aug 2020 15:48:25 +0000
Message-ID: <95591.r468074618@nixpkgs.nixlore.dev>
In-Reply-To: <95591@nixpkgs.nixlore.dev>
References: <95591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95591#pullrequestreview-468074618
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

WFM non-nixos linux x86_64 (not done a full rebuild as it's just a test change)

FWIW there are a few painful time-based tests in `test_base.py` too which fail for me on darwin simply because it's not generous enough with its time budget. But I don't think that's anything new.

Reviewed-by: risicle <risicle@users.noreply.github.com>
