From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] calamares: fix locale errors and update
Date: Mon, 01 Aug 2022 09:44:37 +0000
Message-ID: <184061.rc934340970@nixpkgs.nixlore.dev>
In-Reply-To: <184061@nixpkgs.nixlore.dev>
References: <184061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184061#discussion_r934340970
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/locales.nix b/pkgs/development/libraries/glibc/locales.nix
> @@ -58,7 +58,9 @@ callPackage ./common.nix { inherit stdenv; } {
>    installPhase =
>      ''
>        mkdir -p "$out/lib/locale"
> +      mkdir -p "$out/share/i18n"

```suggestion
      mkdir -p "$out/lib/locale" "$out/share/i18n"
```
