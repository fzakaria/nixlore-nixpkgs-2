From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.experiment-utilities: init at 0.3.3
Date: Sun, 09 Jul 2023 20:23:00 +0000
Message-ID: <242506.rc1257536870@nixpkgs.nixlore.dev>
In-Reply-To: <242506.patch.4ccdd2d01731@nixpkgs.nixlore.dev>
References: <242506@nixpkgs.nixlore.dev> <242506.patch.4ccdd2d01731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242506#discussion_r1257536870
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/experiment-utilities/default.nix b/pkgs/development/python-modules/experiment-utilities/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  version = "0.3.4";
> +
> +  src = fetchFromGitLab {
> +    owner = "creinke";
> +    repo = "exputils";
> +    domain = "gitlab.inria.fr";
> +    # rev = "refs/tags/v${version}";
> +    rev = "164219c11385605501482f8c72832e20844331c4";

Whats up with this?
