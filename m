From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apt-cacher-ng: 3.6.3 -> 3.7.4
Date: Thu, 20 Jan 2022 21:54:56 +0000
Message-ID: <155408.rc789179936@nixpkgs.nixlore.dev>
In-Reply-To: <155408.patch.11e1c6265212@nixpkgs.nixlore.dev>
References: <155408@nixpkgs.nixlore.dev> <155408.patch.11e1c6265212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155408#discussion_r789179936
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apt-cacher-ng/default.nix b/pkgs/servers/http/apt-cacher-ng/default.nix
> @@ -11,19 +11,20 @@
> [...]
>  
>  stdenv.mkDerivation rec {
>    pname = "apt-cacher-ng";
> -  version = "3.6.3";
> +  version = "3.7.4";
>  
>    src = fetchurl {
>      url = "http://ftp.debian.org/debian/pool/main/a/apt-cacher-ng/apt-cacher-ng_${version}.orig.tar.xz";

```suggestion
    url = "https://ftp.debian.org/debian/pool/main/a/apt-cacher-ng/apt-cacher-ng_${version}.orig.tar.xz";
```
