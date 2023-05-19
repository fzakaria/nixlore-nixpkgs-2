From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixelfed: 0.11.5 -> 0.11.6
Date: Fri, 19 May 2023 14:50:52 +0000
Message-ID: <231911.rc1199055616@nixpkgs.nixlore.dev>
In-Reply-To: <231911.rc1198298810@nixpkgs.nixlore.dev>
References: <231911@nixpkgs.nixlore.dev> <231911.rc1198298810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231911#discussion_r1199055616
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/pixelfed/composer-env.nix b/pkgs/servers/web-apps/pixelfed/composer-env.nix
> @@ -4,16 +4,11 @@
> [...]
> -
> -  filterSrc = src:
> -    builtins.filterSource (path: type: type != "directory" || (baseNameOf path != ".git" && baseNameOf path != ".git" && baseNameOf path != ".svn")) src;
> -
>    buildZipPackage = { name, src }:
>      stdenv.mkDerivation {
>        inherit name src;
> -      nativeBuildInputs = [ unzip ];

I think I used a master with some fixes but that's not impossible
