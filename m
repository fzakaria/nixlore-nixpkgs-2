From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Sun, 03 Oct 2021 19:59:41 +0000
Message-ID: <119719.rc720879178@nixpkgs.nixlore.dev>
In-Reply-To: <119719.rc720878836@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.rc720878836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r720879178
X-GitHub-Login: schmittlauch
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

Unfortunately, upstream has the tendency to sometimes re-tag new revisions, causing the hash to change.
Yes, bad behaviour, but thus it makes sense to keep revisions as explicit hashes.
