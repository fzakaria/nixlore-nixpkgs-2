From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go_1_17: remove
Date: Mon, 14 Nov 2022 05:13:46 +0000
Message-ID: <185756.c1313110076@nixpkgs.nixlore.dev>
In-Reply-To: <185756@nixpkgs.nixlore.dev>
References: <185756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185756#issuecomment-1313110076
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR [marked pam_ussh broken](https://github.com/NixOS/nixpkgs/pull/185756/files#diff-5866b8f42c7f2b33b75de02036e9616ed266436df82b85f05f9761224bcd3c90R66), but the NixOS sudo module depends on pam_ussh by setting `usshAuth = true` in https://github.com/NixOS/nixpkgs/blob/b37bcf7ce96fa3879e4b141d9c8b15a78ab23f46/nixos/modules/security/sudo.nix#L248

https://gist.github.com/ivan/3b135fc7795e44b3ff9d95f017de482d is the nixos-rebuild error for nixpkgs master.

(edit: fixed in #201133, thanks)
