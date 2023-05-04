From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doxygen: enable sqlite3 output
Date: Thu, 04 May 2023 16:42:22 +0000
Message-ID: <227485.rc1185261976@nixpkgs.nixlore.dev>
In-Reply-To: <227485.patch.a6a8834043fd@nixpkgs.nixlore.dev>
References: <227485@nixpkgs.nixlore.dev> <227485.patch.a6a8834043fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227485#discussion_r1185261976
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17982,9 +17982,10 @@ with pkgs;
>  
>    dot2tex = with python3.pkgs; toPythonApplication dot2tex;
>  
> -  doxygen = callPackage ../development/tools/documentation/doxygen {
> +

```suggestion
```
