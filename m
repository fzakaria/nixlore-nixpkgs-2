From: "dan4ik605743" <dan4ik605743@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-browser: set meta.broken = false
Date: Thu, 23 Dec 2021 11:14:56 +0000
Message-ID: <148970.rc774500324@nixpkgs.nixlore.dev>
In-Reply-To: <148970.rc771177848@nixpkgs.nixlore.dev>
References: <148970@nixpkgs.nixlore.dev> <148970.rc771177848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148970#discussion_r774500324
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

As for Wayback, I have long wanted to do it for a long time, but it did not work out.
![image](https://user-images.githubusercontent.com/86075850/147232739-dfd84ea4-d2f8-436b-ab90-44b7436b1f05.png)
