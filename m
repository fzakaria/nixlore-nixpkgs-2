From: "ivanbrennan" <ivanbrennan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow unlocking of keyring from greetd
Date: Sun, 18 Jan 2026 17:12:22 +0000
Message-ID: <246197.c3765508003@nixpkgs.nixlore.dev>
In-Reply-To: <246197@nixpkgs.nixlore.dev>
References: <246197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246197#issuecomment-3765508003
X-GitHub-Login: ivanbrennan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#481342 provides [pam_fde_boot_pw](https://git.sr.ht/~kennylevinsen/pam_fde_boot_pw), a PAM module (also written by the author of greetd) that can be used to get automatic keyring unlock working for greetd auto-login.

I'm using it in my config as shown [in this commit](https://codeberg.org/ivanbrennan/nixos-config/commit/d8a77d947838a6e9c5ef117ddf97fb68c577112a).

It would be nice to make it easier to set this up, so I might tackle that in a subsequent PR.
