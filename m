From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Adding Darwin support for barcode package
Date: Thu, 26 Nov 2020 18:49:28 +0000
Message-ID: <105060.rc531188481@nixpkgs.nixlore.dev>
In-Reply-To: <105060.patch.a1e8e529a2ba@nixpkgs.nixlore.dev>
References: <105060@nixpkgs.nixlore.dev> <105060.patch.a1e8e529a2ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105060#discussion_r531188481
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/barcode/default.nix b/pkgs/tools/graphics/barcode/default.nix
> @@ -13,10 +13,12 @@ stdenv.mkDerivation rec {
>    meta = with stdenv.lib; {
>      description = "GNU barcode generator";
>      maintainers = with maintainers; [ raskin ];
> -    platforms = platforms.linux; # Maybe other non-darwin Unix
> +    platforms = platforms.unix; # Maybe other non-darwin Unix

```suggestion
    platforms = platforms.unix;
```
