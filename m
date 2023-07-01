From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pysolfc: 2.16.0 -> 2.20.1
Date: Sat, 01 Jul 2023 21:29:27 +0000
Message-ID: <240599.rc1248983444@nixpkgs.nixlore.dev>
In-Reply-To: <240599.patch.eda43a206a96@nixpkgs.nixlore.dev>
References: <240599@nixpkgs.nixlore.dev> <240599.patch.eda43a206a96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240599#discussion_r1248983444
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/pysolfc/default.nix b/pkgs/games/pysolfc/default.nix
> @@ -1,25 +1,42 @@
> [...]
>    pname = "PySolFC";
> -  version = "2.16.0";
> +  version = "2.20.1";
>  
>    src = fetchzip {
>      url = "https://versaweb.dl.sourceforge.net/project/pysolfc/PySolFC/PySolFC-${version}/PySolFC-${version}.tar.xz";
> -    sha256 = "sha256-kklB16IrDicxqMee1kbxtoqgwcSrMjCV4HP6GtnZxo8=";
> +    sha256 = "sha256-mEnsq8Su0ses+nqoSFC+Wr0MHY7aTDMbtDV8toYVNPY=";

```suggestion
    hash = "sha256-mEnsq8Su0ses+nqoSFC+Wr0MHY7aTDMbtDV8toYVNPY=";
```
