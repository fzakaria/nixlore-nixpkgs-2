From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyscf: init at 1.7.6
Date: Wed, 23 Jun 2021 13:59:25 +0000
Message-ID: <127880.rc657130357@nixpkgs.nixlore.dev>
In-Reply-To: <127880.rc657112658@nixpkgs.nixlore.dev>
References: <127880@nixpkgs.nixlore.dev> <127880.rc657112658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127880#discussion_r657130357
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "pyscf";
> +  version = "1.7.6.post1";
> +
> +  src = fetchFromGitHub {
> +    owner = "pyscf";
> +    repo = pname;
> +    rev = "f6c9c6654dd9609c5e467a1edd5c2c076f793acc";

It is just 2-3 commits behind the release tag. Pulling these two as patches would be exactly equivalent to this commit. So I guess the current version is easier?
