From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wrap neovim but without its configuration file
Date: Mon, 26 Oct 2020 20:09:36 +0000
Message-ID: <101265.rc512237208@nixpkgs.nixlore.dev>
In-Reply-To: <101265.rc509613078@nixpkgs.nixlore.dev>
References: <101265@nixpkgs.nixlore.dev> <101265.rc509613078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101265#discussion_r512237208
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
> @@ -0,0 +1,178 @@
> [...]
> +, nodejs
> +, neovim-unwrapped
> +, bundlerEnv
> +, ruby
> +, pythonPackages
> +, python3Packages
> +, writeText
> +, wrapNeovim2

I'm not sure. It would be best to only have one `wrapNeovim` and maybe a `generateNeovimConfiguration`, but that is probably hard to do without a hard compatibility break.
