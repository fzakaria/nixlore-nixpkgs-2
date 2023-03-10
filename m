From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_vscode-extensions.contextmapper.context-mapper-?= =?utf-8?q?vscode-extension:_init=E2=80=A6?=
Date: Fri, 10 Mar 2023 12:59:33 +0000
Message-ID: <200386.rc1132342314@nixpkgs.nixlore.dev>
In-Reply-To: <200386.patch.ec50349c2b1c@nixpkgs.nixlore.dev>
References: <200386@nixpkgs.nixlore.dev> <200386.patch.ec50349c2b1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200386#discussion_r1132342314
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -630,6 +630,8 @@ let
>          };
>        };
>  
> +      contextmapper.context-mapper-vscode-extension = callPackage ./context-mapper-vscode-extension { };

```suggestion
      contextmapper.context-mapper-vscode-extension = callPackage ./contextmapper.context-mapper-vscode-extension { };
```

Name should match upstream precisely.
