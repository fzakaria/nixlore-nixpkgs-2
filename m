From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] pam: 1.3.1 -> 1.5.1
Date: Sun, 03 Jan 2021 13:13:42 +0000
Message-ID: <107185.c753615093@nixpkgs.nixlore.dev>
In-Reply-To: <107185@nixpkgs.nixlore.dev>
References: <107185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107185#issuecomment-753615093
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This removed  `pam_tally`, in favor of `pam_faillock` (see release notes), but the former is still referenced in `nixos/modules/security/pam.nix`.

We didn't add `pam_faillock` either. There seem to be more regressions with `su` too: https://github.com/NixOS/nixpkgs/issues/108313

 @NeQuissimus what's up with this? Should we revert this for now?
