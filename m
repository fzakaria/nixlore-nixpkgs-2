From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] vscode-extensions: support multiple extension registries
Date: Sun, 23 May 2021 15:48:40 +0000
Message-ID: <121583.rc637565474@nixpkgs.nixlore.dev>
In-Reply-To: <121583@nixpkgs.nixlore.dev>
References: <121583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121583#discussion_r637565474
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/nix-prefetch-vscode-mktplc/nix-prefetch-vscode-mktplc b/pkgs/misc/vscode-extensions/nix-prefetch-vscode-mktplc/nix-prefetch-vscode-mktplc
> @@ -0,0 +1,94 @@
> [...]
> +    exit 1
> +    fi
> +fi
> +# Calculate the SHA
> +SHA="$(nix-hash --flat --base32 --type sha256 "$EXTTMP/$N.zip")"
> +
> +# Clean up.
> +rm -Rf "$EXTTMP"

```suggestion
rm -rf "$EXTTMP"
```
