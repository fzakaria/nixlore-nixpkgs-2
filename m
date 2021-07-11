From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] idutils: fix by using latest gnulib
Date: Sun, 11 Jul 2021 09:22:17 +0000
Message-ID: <129904.rc667450684@nixpkgs.nixlore.dev>
In-Reply-To: <129904.patch.030b3e5a129d@nixpkgs.nixlore.dev>
References: <129904@nixpkgs.nixlore.dev> <129904.patch.030b3e5a129d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129904#discussion_r667450684
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gnulib/default.nix b/pkgs/development/tools/gnulib/default.nix
> @@ -2,12 +2,12 @@
>  
>  stdenv.mkDerivation {
>    pname = "gnulib";
> -  version = "20200223";
> +  version =  "20210702";

```suggestion
  version = "20210702";
```
