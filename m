From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vscode-extensions.svsool.markdown-memo: 0.3.8 -> 0.3.9
Date: Tue, 20 Jul 2021 19:45:11 +0000
Message-ID: <130832.rc673427818@nixpkgs.nixlore.dev>
In-Reply-To: <130832.patch.bada65cce531@nixpkgs.nixlore.dev>
References: <130832@nixpkgs.nixlore.dev> <130832.patch.bada65cce531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130832#discussion_r673427818
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -1013,7 +1013,7 @@ let
>          };
>        };
>  
> -      matklad.rust-analyzer = callPackage ./rust-analyzer { };
> +      matklad.rust-analyzer = callPackage ./rust-analyzer {};

```suggestion
      matklad.rust-analyzer = callPackage ./rust-analyzer { };
```
