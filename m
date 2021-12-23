From: "dan4ik605743" <dan4ik605743@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-browser: set meta.broken = false
Date: Thu, 23 Dec 2021 11:13:45 +0000
Message-ID: <148970.rc774499770@nixpkgs.nixlore.dev>
In-Reply-To: <148970.rc771177848@nixpkgs.nixlore.dev>
References: <148970@nixpkgs.nixlore.dev> <148970.rc771177848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148970#discussion_r774499770
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/yandex-browser/default.nix b/pkgs/applications/networking/browsers/yandex-browser/default.nix
> @@ -50,11 +50,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "yandex-browser";
> -  version = "21.6.2.817-1";
> +  version = "21.9.1.600-1";
>  
>    src = fetchurl {
>      url = "http://repo.yandex.ru/yandex-browser/deb/pool/main/y/${pname}-beta/${pname}-beta_${version}_amd64.deb";

> Returns a 404. Shall we upload this to web.archive.org?

The new version came out. They do not leave old links, immediately change the main one. Right now I'll fix everything.
