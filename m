From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Migrate qt515
Date: Fri, 01 Jan 2021 08:01:39 +0000
Message-ID: <106742.rc550743902@nixpkgs.nixlore.dev>
In-Reply-To: <106742.r560576008@nixpkgs.nixlore.dev>
References: <106742@nixpkgs.nixlore.dev> <106742.r560576008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106742#discussion_r550743902
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/scribus/default.nix b/pkgs/applications/office/scribus/default.nix
> @@ -44,11 +44,11 @@ in stdenv.mkDerivation rec {
>      done
>    '';
>  
> -  meta = {
> -    maintainers = [ stdenv.lib.maintainers.marcweber ];
> -    platforms = stdenv.lib.platforms.linux;
> +  meta = with stdenv.lib; {

How does this changes for scribus have anything to do with qt515? Seems they are already using qt515:

https://github.com/NixOS/nixpkgs/blob/f0faa10d8a29c16dfbbecd76f2d974915cd9728c/pkgs/top-level/all-packages.nix#L24033-L24037

Probably a merge conflict resolution issue.
