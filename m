From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyscf: init at 1.7.6
Date: Wed, 23 Jun 2021 13:57:51 +0000
Message-ID: <127880.rc657128839@nixpkgs.nixlore.dev>
In-Reply-To: <127880.rc657112658@nixpkgs.nixlore.dev>
References: <127880@nixpkgs.nixlore.dev> <127880.rc657112658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127880#discussion_r657128839
X-GitHub-Login: markuskowa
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

Sounds like it boils down to a single issue. Is it also a single (or a few) commits that fix the issue? If yes, you could simply pull them in as patches.
