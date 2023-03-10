From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_vscode-extensions.contextmapper.context-mapper-?= =?utf-8?q?vscode-extension:_init=E2=80=A6?=
Date: Fri, 10 Mar 2023 13:03:20 +0000
Message-ID: <200386.rc1132346684@nixpkgs.nixlore.dev>
In-Reply-To: <200386@nixpkgs.nixlore.dev>
References: <200386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200386#discussion_r1132346684
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/context-mapper-vscode-extension/default.nix b/pkgs/applications/editors/vscode/extensions/context-mapper-vscode-extension/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, vscode-utils, substituteAll, graphviz, jdk11 }:
> +vscode-utils.buildVscodeMarketplaceExtension rec {
> +  mktplcRef = {
> +    name = "context-mapper-vscode-extension";
> +    publisher = "contextmapper";
> +    version = "6.6.1";

```suggestion
    version = "6.7.0";
```
