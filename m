From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-prefetch-vscode-marketplace, nix-prefetch-openvsx: init at 0.1.0
Date: Sun, 30 Oct 2022 18:11:43 +0000
Message-ID: <161369.rc1008905758@nixpkgs.nixlore.dev>
In-Reply-To: <161369.patch.49766a0213de@nixpkgs.nixlore.dev>
References: <161369@nixpkgs.nixlore.dev> <161369.patch.49766a0213de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161369#discussion_r1008905758
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extension-registries/vscode-marketplace/nix-prefetch-vscode-marketplace/nix-prefetch-vscode-marketplace b/pkgs/applications/editors/vscode/extension-registries/vscode-marketplace/nix-prefetch-vscode-marketplace/nix-prefetch-vscode-marketplace
> @@ -0,0 +1,159 @@
> [...]
> +  -h, --help                Print this help and exit.
> +  -H, --no-hash             Do not print the nix-hash value of this extension.
> +                            Since the current way to get the extension version
> +                            from the vscode marketplace
> +                            is to download and extract the VSIX file
> +                            this will not save the fetching time
> +                            as it does for the Open VSX Registry.
> +			    This implies \`-A\`.

```suggestion
                            This implies \`-A\`.
```
Please don't mix tabs and spaces
