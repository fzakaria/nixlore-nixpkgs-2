From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: build fuse2fs and add output for fuse2fs
Date: Wed, 23 Mar 2022 02:47:41 +0000
Message-ID: <163882.rc832797628@nixpkgs.nixlore.dev>
In-Reply-To: <163882.patch.b7dcb6e2c70d@nixpkgs.nixlore.dev>
References: <163882@nixpkgs.nixlore.dev> <163882.patch.b7dcb6e2c70d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163882#discussion_r832797628
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/e2fsprogs/default.nix b/pkgs/tools/filesystems/e2fsprogs/default.nix
> @@ -62,6 +66,10 @@ stdenv.mkDerivation rec {
>      if [ -f $out/lib/${pname}/e2scrub_all_cron ]; then
>        mv $out/lib/${pname}/e2scrub_all_cron $bin/bin/
>      fi
> +

```suggestion
```
