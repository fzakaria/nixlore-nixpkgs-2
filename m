From: "cornedor" <cornedor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_18: 18.17.1 -> 18.18.0
Date: Mon, 25 Sep 2023 09:59:36 +0000
Message-ID: <257236.rc1335666930@nixpkgs.nixlore.dev>
In-Reply-To: <257236.patch.ca855a12a656@nixpkgs.nixlore.dev>
References: <257236@nixpkgs.nixlore.dev> <257236.patch.ca855a12a656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257236#discussion_r1335666930
X-GitHub-Login: cornedor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/v18.nix b/pkgs/development/web/nodejs/v18.nix
> @@ -8,7 +8,7 @@ let
>  in
>  buildNodejs {
>    inherit enableNpm;
> -  version = "18.17.1";
> +  version = "18.18.0";
>    sha256 = "sha256-8hXPA9DwDwesC2dMaBn4BMFULhbxUtoEmAAirsz15lo=";

The hash need an update

```
error: hash mismatch in fixed-output derivation '/nix/store/8vsl6zffzjl1jw9b8agsrvvdil00lf94-node-v18.18.0.tar.xz.drv':
         specified: sha256-8hXPA9DwDwesC2dMaBn4BMFULhbxUtoEmAAirsz15lo=
            got:    sha256-5NTbrDY02Z+JLwDbR9p4+YSTwzlYLoqV+y3Vn1z+D5A=
```
