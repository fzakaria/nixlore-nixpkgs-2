From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.dbaeumer.vscode-eslint: Init at 2.1.14
Date: Sat, 16 Jan 2021 16:00:38 +0000
Message-ID: <109534.rc558940596@nixpkgs.nixlore.dev>
In-Reply-To: <109534.patch.241b5959a06f@nixpkgs.nixlore.dev>
References: <109534@nixpkgs.nixlore.dev> <109534.patch.241b5959a06f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109534#discussion_r558940596
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -127,6 +127,18 @@ let
> [...]
> +        mktplcRef = {
> +          name = "vscode-eslint";
> +          publisher = "dbaeumer";
> +          version = "2.1.14";
> +          sha256 = "sha256-bVGmp871yu1Llr3uJ+CCosDsrxJtD4b1+CR+omMUfIQ=";
> +        };
> +        meta = {
> +          license = stdenv.lib.licenses.mit;

```suggestion
          license = lib.licenses.mit;
```

For new packages or updates using stdenv.lib is no longer allowed per contributing guide.
