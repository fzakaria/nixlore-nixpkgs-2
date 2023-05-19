From: "spectre256" <spectre256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catppuccin-plymouth: init at unstable-2022-12-10
Date: Fri, 19 May 2023 16:08:19 +0000
Message-ID: <232651.rc1199134517@nixpkgs.nixlore.dev>
In-Reply-To: <232651.patch.7924b821f7dd@nixpkgs.nixlore.dev>
References: <232651@nixpkgs.nixlore.dev> <232651.patch.7924b821f7dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232651#discussion_r1199134517
X-GitHub-Login: spectre256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/catppuccin-plymouth/default.nix b/pkgs/data/themes/catppuccin-plymouth/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "catppuccin";
> +    repo = "plymouth";
> +    rev = "d4105cf336599653783c34c4a2d6ca8c93f9281c";
> +    sha256 = "sha256-quBSH8hx3gD7y1JNWAKQdTk3CmO4t1kVo4cOGbeWlNE=";
> +  } + /themes/catppuccin-${variant};
> +

Quick question: since I'm not defining a patch, configure, or build phase, should I set `dontPatch`, `dontConfigure`, and `dontBuild`?
