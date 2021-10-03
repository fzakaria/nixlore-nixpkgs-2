From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Sun, 03 Oct 2021 20:31:35 +0000
Message-ID: <119719.rc720885179@nixpkgs.nixlore.dev>
In-Reply-To: <119719.rc720878836@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.rc720878836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r720885179
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/seahub/default.nix b/pkgs/development/python-modules/seahub/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +python3Packages.buildPythonPackage rec {
> +  pname = "seahub";
> +  version = "8.0.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "haiwen";
> +    repo = "seahub";
> +    rev = "4f7bb3f617dd847cf0a6b33c0bfb567b44c06059";

Then please add a comment explaining the situation for the next person looking at this.
