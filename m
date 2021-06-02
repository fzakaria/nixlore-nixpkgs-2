From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gamemode: init at 1.6.1
Date: Wed, 02 Jun 2021 01:03:27 +0000
Message-ID: <123433.rc643580644@nixpkgs.nixlore.dev>
In-Reply-To: <123433.rc642870016@nixpkgs.nixlore.dev>
References: <123433@nixpkgs.nixlore.dev> <123433.rc642870016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123433#discussion_r643580644
X-GitHub-Login: kira-bruneau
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

Right, thanks :slightly_smiling_face: I'm not sure why I added that...
