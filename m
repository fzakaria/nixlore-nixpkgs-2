From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] vscode-extensions: support multiple extension registries
Date: Mon, 24 May 2021 07:02:56 +0000
Message-ID: <121583.rc637732600@nixpkgs.nixlore.dev>
In-Reply-To: <121583.rc637565715@nixpkgs.nixlore.dev>
References: <121583@nixpkgs.nixlore.dev> <121583.rc637565715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121583#discussion_r637732600
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/nix-prefetch-openvsx/nix-prefetch-openvsx b/pkgs/misc/vscode-extensions/nix-prefetch-openvsx/nix-prefetch-openvsx
> @@ -0,0 +1,97 @@
> [...]
> +Options:
> +  -h, --help    Print this help and exit
> +END_HELP
> +
> +            exit 0
> +            ;;
> +        *)
> +            if test "$#" -lt 2; then

Applied.
