From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archivebox: refactor and fix
Date: Tue, 08 Feb 2022 20:58:24 +0000
Message-ID: <158704.rc802052393@nixpkgs.nixlore.dev>
In-Reply-To: <158704.patch.fa756c83f3ab@nixpkgs.nixlore.dev>
References: <158704@nixpkgs.nixlore.dev> <158704.patch.fa756c83f3ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158704#discussion_r802052393
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/archivebox/default.nix b/pkgs/applications/misc/archivebox/default.nix
> @@ -1,27 +1,22 @@
> [...]
> +        };
> +      });
>      };
> -  });
> +  };
>  in
>  
>  buildPythonApplication rec {

```suggestion
python.pkgs.buildPythonApplication rec {
```
