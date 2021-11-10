From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.valentjn.vscode-ltex: init at 13.0.0
Date: Wed, 10 Nov 2021 00:20:14 +0000
Message-ID: <145001.rc746150139@nixpkgs.nixlore.dev>
In-Reply-To: <145001.patch.784181aca906@nixpkgs.nixlore.dev>
References: <145001@nixpkgs.nixlore.dev> <145001.patch.784181aca906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145001#discussion_r746150139
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -1597,6 +1598,34 @@ let
> [...]
> +        vsix = fetchurl {
> +           name = "${mktplcRef.publisher}-${mktplcRef.name}.zip";
> +           url = "https://github.com/valentjn/vscode-ltex/releases/download/${mktplcRef.version}/vscode-ltex-${mktplcRef.version}-offline-linux-x64.vsix";
> +           sha256 = "6db4846dee4e394f7bcfb7e29520d45d6bc1534482ba73cf40cd5edf3f6ec266";
> +        };
> +
> +        nativeBuildInputs = [ jq moreutils ];
> +

```suggestion

        buildInputs = [ jdk ];

```
