From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xarchiver: 0.5.4.14 -> 0.5.4.17
Date: Thu, 13 May 2021 20:17:27 +0000
Message-ID: <122848.rc632078277@nixpkgs.nixlore.dev>
In-Reply-To: <122848.patch.ee274a377418@nixpkgs.nixlore.dev>
References: <122848@nixpkgs.nixlore.dev> <122848.patch.ee274a377418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122848#discussion_r632078277
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/xarchiver/default.nix b/pkgs/tools/archivers/xarchiver/default.nix
> @@ -2,18 +2,18 @@
> [...]
>    pname = "xarchiver";
>  
>    src = fetchFromGitHub {
>      owner = "ib";
>      repo = "xarchiver";
> -    rev = version;
> -    sha256 = "1iklwgykgymrwcc5p1cdbh91v0ih1m58s3w9ndl5kyd44bwlb7px";
> +    rev = "${version}";

```suggestion
    rev = version;
```
