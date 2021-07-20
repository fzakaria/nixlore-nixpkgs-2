From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vscode-extensions.svsool.markdown-memo: 0.3.8 -> 0.3.9
Date: Tue, 20 Jul 2021 19:45:19 +0000
Message-ID: <130832.rc673427969@nixpkgs.nixlore.dev>
In-Reply-To: <130832.patch.bada65cce531@nixpkgs.nixlore.dev>
References: <130832@nixpkgs.nixlore.dev> <130832.patch.bada65cce531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130832#discussion_r673427969
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -919,12 +919,12 @@ let
>          };
>        };
>  
> -      ms-vscode.cpptools = callPackage ./cpptools { };
> +      ms-vscode.cpptools = callPackage ./cpptools {};
>  
> -      ms-vscode-remote.remote-ssh = callPackage ./remote-ssh { };
> +      ms-vscode-remote.remote-ssh = callPackage ./remote-ssh {};

```suggestion
      ms-vscode-remote.remote-ssh = callPackage ./remote-ssh { };
```
