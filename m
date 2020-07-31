From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacevim: init at v1.5.0
Date: Fri, 31 Jul 2020 20:53:30 +0000
Message-ID: <93365.rc463832483@nixpkgs.nixlore.dev>
In-Reply-To: <93365.rc463698977@nixpkgs.nixlore.dev>
References: <93365@nixpkgs.nixlore.dev> <93365.rc463698977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93365#discussion_r463832483
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/spacevim/default.nix b/pkgs/applications/editors/spacevim/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "SpaceVim";
> +    repo = "SpaceVim";
> +    rev = "c937c0e2fd37207c36c8c5e53b36c41d7222fee6";
> +    sha256 = "141fl5g6i2h72dk5121v3mc0bwb812hd8qa5qw83jyz9q20jcsgn";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper vim-customized];

I appreciate it; 

I would +1 just having a lint check against `nixfmt` or something one day :+1:
