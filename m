From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tmux-onedark-theme: init
Date: Sat, 28 Nov 2020 04:40:48 +0000
Message-ID: <89623.rc531859685@nixpkgs.nixlore.dev>
In-Reply-To: <89623.patch.51649fc89597@nixpkgs.nixlore.dev>
References: <89623@nixpkgs.nixlore.dev> <89623.patch.51649fc89597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89623#discussion_r531859685
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -202,6 +202,18 @@ in rec {
> [...]
> +    src = pkgs.fetchFromGitHub {
> +      owner = "odedlaz";
> +      repo = "tmux-onedark-theme";
> +      rev = "3607ef889a47dd3b4b31f66cda7f36da6f81b85c";
> +      sha256 = "19jljshwp2p83b634cd1mw69091x42jj0dg40ipw61qy6642h2m5";
> +    };
> +  };
> +

```suggestion
```
