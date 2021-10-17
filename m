From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: Remove compatibility patch for Plasma
Date: Sun, 17 Oct 2021 11:24:44 +0000
Message-ID: <141881.c945095600@nixpkgs.nixlore.dev>
In-Reply-To: <141881@nixpkgs.nixlore.dev>
References: <141881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141881#issuecomment-945095600
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The afdko seems to be a regression tracked here:
- https://github.com/NixOS/nixpkgs/issues/141423.

I'll revert 3cb48a9 as proposed there and re-run the plasma tests.
