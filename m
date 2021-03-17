From: "jackgerrits" <jackgerrits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vowpal-wabbit: init at 8.9.2
Date: Wed, 17 Mar 2021 20:42:29 +0000
Message-ID: <116645.rc596367479@nixpkgs.nixlore.dev>
In-Reply-To: <116645.rc596363846@nixpkgs.nixlore.dev>
References: <116645@nixpkgs.nixlore.dev> <116645.rc596363846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116645#discussion_r596367479
X-GitHub-Login: jackgerrits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/machine-learning/vowpal-wabbit/default.nix b/pkgs/applications/science/machine-learning/vowpal-wabbit/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +let
> +  version = "8.9.2";
> +in
> +stdenv.mkDerivation {
> +  pname = "vowpal-wabbit";
> +  version = "${version}";
> +  src =
> +    fetchgit {

I wasn't able to use `fetchFromGitHub` as it seems like it does not support downloading submodules
