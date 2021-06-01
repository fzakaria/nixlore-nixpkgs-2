From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gamemode: init at 1.6.1
Date: Tue, 01 Jun 2021 07:57:39 +0000
Message-ID: <123433.rc642870016@nixpkgs.nixlore.dev>
In-Reply-To: <123433.patch.caac437b9b48@nixpkgs.nixlore.dev>
References: <123433@nixpkgs.nixlore.dev> <123433.patch.caac437b9b48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123433#discussion_r642870016
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/gamemode/default.nix b/pkgs/tools/games/gamemode/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +  pname = "gamemode";
> +  version = "1.6.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "FeralInteractive";
> +    repo = pname;
> +    rev = version;
> +    fetchSubmodules = true;

Repo has no submodules.
