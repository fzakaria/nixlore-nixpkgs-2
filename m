From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ms-python.python: fix #139813 and #137314 (lttng-ust and libstdc++ errors)
Date: Sat, 16 Oct 2021 15:45:30 +0000
Message-ID: <140564.rc730279035@nixpkgs.nixlore.dev>
In-Reply-To: <140564.patch.1ed093d9c0cc@nixpkgs.nixlore.dev>
References: <140564@nixpkgs.nixlore.dev> <140564.patch.1ed093d9c0cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140564#discussion_r730279035
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/python/default.nix b/pkgs/misc/vscode-extensions/python/default.nix
> @@ -75,6 +93,20 @@ in vscode-utils.buildVscodeMarketplaceExtension rec {
>      # Patch `packages.json` so that nix's *ctags* is used as default value for `python.workspaceSymbols.ctagsPath`.
>      substituteInPlace "./package.json" \
>        --replace "\"default\": \"ctags\"" "\"default\": \"${ctagsDefaultsTo}\""
> +
> +
> +    # Similar cleanup to what's done in the `debugpy` python package.

```suggestion

    # Similar cleanup to what's done in the `debugpy` python package.
```
