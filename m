From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacevim: init at v1.5.0
Date: Fri, 31 Jul 2020 20:43:23 +0000
Message-ID: <93365.rc463826284@nixpkgs.nixlore.dev>
In-Reply-To: <93365.rc463698977@nixpkgs.nixlore.dev>
References: <93365@nixpkgs.nixlore.dev> <93365.rc463698977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93365#discussion_r463826284
X-GitHub-Login: jonringer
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

when you read a few hundred expressions a day, it does become a particular eye sore. But a agreed that is a small nit.

Reviewing the whole PR will cost a lot of time, and i still have 200+ other github notifications to attend to :(
