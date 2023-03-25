From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_vscode-extensions.contextmapper.context-mapper-?= =?utf-8?q?vscode-extension:_init=E2=80=A6?=
Date: Sat, 25 Mar 2023 12:52:02 +0000
Message-ID: <200386.rc1148364101@nixpkgs.nixlore.dev>
In-Reply-To: <200386.rc1148363935@nixpkgs.nixlore.dev>
References: <200386@nixpkgs.nixlore.dev> <200386.rc1148363935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200386#discussion_r1148364101
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/contextmapper.context-mapper-vscode-extension/default.nix b/pkgs/applications/editors/vscode/extensions/contextmapper.context-mapper-vscode-extension/default.nix
> @@ -0,0 +1,33 @@
> +{ graphviz
> +, jre
> +, lib
> +, makeWrapper
> +, substituteAll
> +, vscode-utils
> +}:
> +vscode-utils.buildVscodeMarketplaceExtension rec {

Sorry about that and thx for the help.
