From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd-boot: Add support for an XBOOTLDR partition
Date: Wed, 29 Nov 2023 12:53:39 +0000
Message-ID: <260241.r1755200559@nixpkgs.nixlore.dev>
In-Reply-To: <260241@nixpkgs.nixlore.dev>
References: <260241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260241#pullrequestreview-1755200559
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes to the `systemd-boot-builder.py` and `systemd-boot.nix` files seem good as far as I am concerned. 
Thanks you for submitting this change and taking the time to get it to completion, even though you had big conflicts to change with the migration to bootspec.
Still some minors changes to address from other reviewers and conflicts with the release notes and I think we can merge that.
As a minor piece of advice, please do not make changes to code that is not directly related to your PR, even if cosmetic or very minor, it makes it more difficult to review.

Reviewed-by: JulienMalka <JulienMalka@users.noreply.github.com>
