From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin: generate apple packages preparing for update macos sdk
Date: Sun, 17 Jan 2021 16:21:26 +0000
Message-ID: <108590.rc559203732@nixpkgs.nixlore.dev>
In-Reply-To: <108590.patch.9d5cece352e8@nixpkgs.nixlore.dev>
References: <108590@nixpkgs.nixlore.dev> <108590.patch.9d5cece352e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108590#discussion_r559203732
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/generate-sdk-packages.sh b/pkgs/os-specific/darwin/apple-source-releases/generate-sdk-packages.sh
> @@ -0,0 +1,29 @@
> [...]
> +#   generate-sdk-packages.sh macos 11.0.1
> +
> +cd $(dirname "$0")
> +
> +sdkName="$1-$2"
> +outfile="$sdkName.nix"
> +
> +>$outfile echo "# Generate by:  ./$(basename "$0") $1 $2

```suggestion
>$outfile echo "# Generated using:  ./$(basename "$0") $1 $2
```
