From: "charlieshanley" <charlieshanley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python3-gnutls: init at 3.1.9
Date: Mon, 20 Sep 2021 13:47:29 +0000
Message-ID: <138707.rc712183741@nixpkgs.nixlore.dev>
In-Reply-To: <138707.patch.d492860ff73c@nixpkgs.nixlore.dev>
References: <138707@nixpkgs.nixlore.dev> <138707.patch.d492860ff73c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138707#discussion_r712183741
X-GitHub-Login: charlieshanley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python3-gnutls/default.nix b/pkgs/development/python-modules/python3-gnutls/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  version = "3.1.9";
> +
> +  disabled = !isPy3k;
> +
> +  src = fetchFromGitHub {
> +    owner = "AGProjects";
> +    repo = "python3-gnutls";
> +    rev = "324b78f7cd3d9fe58c89c7f0b2bf94199bd6a6e5"; # version not tagged

Darcs patch was sent to upstream tagging the version, but is not yet accepted.
