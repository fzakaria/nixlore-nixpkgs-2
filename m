From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starfetch: init at 0.0.2
Date: Sat, 16 Apr 2022 17:37:39 +0000
Message-ID: <167541.rc851653435@nixpkgs.nixlore.dev>
In-Reply-To: <167541.patch.e008bf75ab66@nixpkgs.nixlore.dev>
References: <167541@nixpkgs.nixlore.dev> <167541.patch.e008bf75ab66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167541#discussion_r851653435
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/starfetch/default.nix b/pkgs/tools/misc/starfetch/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Haruno19";
> +    repo = "starfetch";
> +    rev = "7d648f32226b35c6bd41ea88425fbf779d72367e";
> +    sha256 = "sha256-G/PqALWIjRJWT8jrOK/dOBX98W5y9i1mXzjZVWzz5RQ=";
> +  };
> +
> +  installPhase = ''

Needs pre and post hooks
