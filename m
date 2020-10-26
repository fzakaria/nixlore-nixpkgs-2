From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wrap neovim but without its configuration file
Date: Mon, 26 Oct 2020 21:34:01 +0000
Message-ID: <101265.rc512282477@nixpkgs.nixlore.dev>
In-Reply-To: <101265.rc509613078@nixpkgs.nixlore.dev>
References: <101265@nixpkgs.nixlore.dev> <101265.rc509613078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101265#discussion_r512282477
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

If that is the intention, maybe its best to make that explicit and call it `wrapNeovimUnstable`?
