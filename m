From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optparse-bash: Init at 2021-06-13
Date: Sat, 08 May 2021 19:15:02 +0000
Message-ID: <121937.rc628785967@nixpkgs.nixlore.dev>
In-Reply-To: <121937.rc627771101@nixpkgs.nixlore.dev>
References: <121937@nixpkgs.nixlore.dev> <121937.rc627771101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121937#discussion_r628785967
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/optparse-bash/default.nix b/pkgs/development/libraries/optparse-bash/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "nk412";
> +    repo = pname;
> +    rev = "0dfc5a3344feafc818b1fb051e4bebd195d18893";
> +    sha256 = "sha256-fFDKU4ZQxrDokxwjHpXQaL3XGwdrSPugQSJbXMi6tJY=";
> +  };
> +
> +  propagatedBuildInputs = [ gnused ];

> Would substituteInPlace be available at run time?

Nope, only at build time.
