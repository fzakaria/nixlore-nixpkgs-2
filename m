From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bup: Fix par2 path patching
Date: Mon, 22 Feb 2021 07:11:17 +0000
Message-ID: <113898.rc580024377@nixpkgs.nixlore.dev>
In-Reply-To: <113898.patch.5e652b35db88@nixpkgs.nixlore.dev>
References: <113898@nixpkgs.nixlore.dev> <113898.patch.5e652b35db88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113898#discussion_r580024377
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/bup/default.nix b/pkgs/tools/backup/bup/default.nix
> @@ -33,7 +33,7 @@ stdenv.mkDerivation {
>      substituteInPlace Makefile --replace "-Werror" ""
>      substituteInPlace Makefile --replace "./format-subst.pl" "${perl}/bin/perl ./format-subst.pl"

```suggestion
```

```
119:substituteStream(): WARNING: pattern './format-subst.pl' doesn't match anything in file 'Makefile'
```
