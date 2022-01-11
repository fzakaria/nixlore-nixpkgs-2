From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] curl: update build configuration
Date: Tue, 11 Jan 2022 17:06:07 +0000
Message-ID: <145610.rc782357035@nixpkgs.nixlore.dev>
In-Reply-To: <145610.rc781443374@nixpkgs.nixlore.dev>
References: <145610@nixpkgs.nixlore.dev> <145610.rc781443374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145610#discussion_r782357035
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
> @@ -89,23 +105,28 @@ stdenv.mkDerivation rec {
>    '';
>  
>    configureFlags = [
> +      # Build without manual
> +      "--disable-manual"

`ls -lah ./result-man/share/man/man1`
```
того 56K
dr-xr-xr-x 2 root root    4 янв  1  1970 .
dr-xr-xr-x 3 root root    3 янв  1  1970 ..
-r--r--r-- 9 root root  52K янв  1  1970 curl.1.gz
-r--r--r-- 9 root root 1,8K янв  1  1970 curl-config.1.gz

```
