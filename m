From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] regpg: init at 1.11
Date: Sat, 25 Jun 2022 14:32:42 +0000
Message-ID: <178526.rc906690599@nixpkgs.nixlore.dev>
In-Reply-To: <178526.patch.5efa54db61ec@nixpkgs.nixlore.dev>
References: <178526@nixpkgs.nixlore.dev> <178526.patch.5efa54db61ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178526#discussion_r906690599
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/regpg/default.nix b/pkgs/tools/security/regpg/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "fanf2";
> +    repo = "regpg";
> +    rev = "regpg-${version}";
> +    sha256 = "2ea99950804078190e1cc2a76d4740e3fdd5395a9043db3f3fe86bf2477d3a7d";
> +  };
> +
> +  nativeBuildInputs = [ git perlEnv ];

is git still needed? (haven't checked the source)
