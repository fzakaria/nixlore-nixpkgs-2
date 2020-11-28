From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tmux-onedark-theme: init
Date: Sat, 28 Nov 2020 18:32:54 +0000
Message-ID: <89623.rc532091987@nixpkgs.nixlore.dev>
In-Reply-To: <89623.patch.51649fc89597@nixpkgs.nixlore.dev>
References: <89623@nixpkgs.nixlore.dev> <89623.patch.51649fc89597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89623#discussion_r532091987
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -202,6 +202,17 @@ in rec {
> [...]
> +    version = "unstable-2020-06-07";
> +    src = fetchFromGitHub {
> +      owner = "odedlaz";
> +      repo = "tmux-onedark-theme";
> +      rev = "3607ef889a47dd3b4b31f66cda7f36da6f81b85c";
> +      sha256 = "19jljshwp2p83b634cd1mw69091x42jj0dg40ipw61qy6642h2m5";
> +    };
> +  };

```suggestion

  onedark-theme = mkDerivation {
    pluginName = "onedark-theme";
    version = "unstable-2020-06-07";
    src = fetchFromGitHub {
      owner = "odedlaz";
      repo = "tmux-onedark-theme";
      rev = "3607ef889a47dd3b4b31f66cda7f36da6f81b85c";
      sha256 = "19jljshwp2p83b634cd1mw69091x42jj0dg40ipw61qy6642h2m5";
    };
  };
```
