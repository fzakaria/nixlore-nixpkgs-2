From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-exts/ms-dotnettools-csharp: Init at 1.23.2
Date: Wed, 24 Feb 2021 06:51:25 +0000
Message-ID: <100181.rc581672336@nixpkgs.nixlore.dev>
In-Reply-To: <100181.patch.3752605627e1@nixpkgs.nixlore.dev>
References: <100181@nixpkgs.nixlore.dev> <100181.patch.3752605627e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100181#discussion_r581672336
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -141,6 +141,8 @@ let
>          };
>        };
>  
> +      ms-dotnettools.csharp = callPackage ./ms-dotnettools-csharp {};

```suggestion
      ms-dotnettools.csharp = callPackage ./ms-dotnettools-csharp { };
```
