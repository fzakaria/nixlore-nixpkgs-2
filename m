From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.tensorflow-datasets: 4.8.2 -> 4.9.2
Date: Wed, 12 Jul 2023 19:55:33 +0000
Message-ID: <243010.rc1261663166@nixpkgs.nixlore.dev>
In-Reply-To: <243010.patch.7a99f315db56@nixpkgs.nixlore.dev>
References: <243010@nixpkgs.nixlore.dev> <243010.patch.7a99f315db56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243010#discussion_r1261663166
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mwxml/default.nix b/pkgs/development/python-modules/mwxml/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +, mwtypes
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "mwxml";
> +  version = "0.3.3";
> +
> +  src = fetchPypi {

why not `fetchFromGitHub`?
