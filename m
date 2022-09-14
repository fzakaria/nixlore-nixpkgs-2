From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldmud: init at 3.6.6
Date: Wed, 14 Sep 2022 14:41:25 +0000
Message-ID: <190682.rc970906959@nixpkgs.nixlore.dev>
In-Reply-To: <190682.rc970881894@nixpkgs.nixlore.dev>
References: <190682@nixpkgs.nixlore.dev> <190682.rc970881894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190682#discussion_r970906959
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ldmud/default.nix b/pkgs/games/ldmud/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = pname;
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-2TaFt+T9B5Df6KWRQcbhY1E1D6NISb0oqLgyX47f5lI=";
> +  };
> +
> +  sourceRoot = "source/src";

Implemented in [30182ef](https://github.com/NixOS/nixpkgs/pull/190682/commits/30182ef93e7bdc7be7625b9a0e0988b469569675).
