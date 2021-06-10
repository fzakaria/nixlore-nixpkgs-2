From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rcs: 5.9.4 -> 5.10.0
Date: Thu, 10 Jun 2021 21:44:19 +0000
Message-ID: <112014.rc649552798@nixpkgs.nixlore.dev>
In-Reply-To: <112014.patch.f72571784cf2@nixpkgs.nixlore.dev>
References: <112014@nixpkgs.nixlore.dev> <112014.patch.f72571784cf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112014#discussion_r649552798
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/rcs/default.nix b/pkgs/applications/version-management/rcs/default.nix
> @@ -68,6 +55,6 @@ stdenv.mkDerivation rec {
>  
>      license = lib.licenses.gpl3Plus;
>      maintainers = with lib.maintainers; [ eelco ];
> -    platforms = lib.platforms.unix;
> +    platforms = lib.platforms.all;

This doesn't look right to me.  I doubt RCS supports Windows?
