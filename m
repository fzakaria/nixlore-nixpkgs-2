From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curlftpfs: fix sandboxed builds on darwin
Date: Mon, 17 May 2021 17:34:52 +0000
Message-ID: <123133.rc633726027@nixpkgs.nixlore.dev>
In-Reply-To: <123133.patch.c951b0e90c96@nixpkgs.nixlore.dev>
References: <123133@nixpkgs.nixlore.dev> <123133.patch.c951b0e90c96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123133#discussion_r633726027
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/curlftpfs/default.nix b/pkgs/tools/filesystems/curlftpfs/default.nix
> @@ -2,10 +2,19 @@
>  
>  stdenv.mkDerivation {
>    name = "curlftpfs-0.9.2";
> +
>    src = fetchurl {
>      url = "mirror://sourceforge/curlftpfs/curlftpfs-0.9.2.tar.gz";

```suggestion
    url = "mirror://sourceforge/curlftpfs/curlftpfs-${version}.tar.gz";
```
