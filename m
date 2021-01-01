From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Migrate qt515
Date: Fri, 01 Jan 2021 22:32:43 +0000
Message-ID: <106742.rc550814536@nixpkgs.nixlore.dev>
In-Reply-To: <106742.rc550743902@nixpkgs.nixlore.dev>
References: <106742@nixpkgs.nixlore.dev> <106742.rc550743902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106742#discussion_r550814536
X-GitHub-Login: freezeboy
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

Oh yes, strange, I dont't remember what happened I remove this commit
