From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_vscode-extensions.contextmapper.context-mapper-?= =?utf-8?q?vscode-extension:_init=E2=80=A6?=
Date: Fri, 10 Mar 2023 13:04:52 +0000
Message-ID: <200386.rc1132348420@nixpkgs.nixlore.dev>
In-Reply-To: <200386@nixpkgs.nixlore.dev>
References: <200386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200386#discussion_r1132348420
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/context-mapper-vscode-extension/default.nix b/pkgs/applications/editors/vscode/extensions/context-mapper-vscode-extension/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +      inherit jdk11;
> +    })
> +  ];
> +
> +  nativeBuildInputs = [ graphviz ];
> +
> +  meta = with lib; {
> +    description = "An open source tool providing a Domain-specific Language based on Domain-Driven Design (DDD) patterns for context mapping and service decomposition";

```suggestion
    description = "A VSCode extension for Context Mapper";
```
