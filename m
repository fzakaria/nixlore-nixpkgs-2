From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 0ad A24b building now
Date: Thu, 25 Feb 2021 18:53:27 +0000
Message-ID: <114386.rc583084483@nixpkgs.nixlore.dev>
In-Reply-To: <114386.patch.d1dad9125341@nixpkgs.nixlore.dev>
References: <114386@nixpkgs.nixlore.dev> <114386.patch.d1dad9125341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114386#discussion_r583084483
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/0ad/game.nix b/pkgs/games/0ad/game.nix
> @@ -1,30 +1,115 @@
> [...]
> +   libsodium
> +   fmt
> +   libidn
> +   cargo
> +   rustc
> +   python3
> +   yasm
> +   nspr] ++ lib.optional withEditor wxGTK;

The closing `]` should be after a linebreak.

The following style is commonly found in nixpkgs:
```nix
myListOfThings = [
  somePackage
] + lib.optinal false package;
```
