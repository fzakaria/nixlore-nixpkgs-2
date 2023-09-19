From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langid: init at 1.1.6
Date: Tue, 19 Sep 2023 12:30:59 +0000
Message-ID: <255499.rc1330050515@nixpkgs.nixlore.dev>
In-Reply-To: <255499.patch.646b6a141576@nixpkgs.nixlore.dev>
References: <255499@nixpkgs.nixlore.dev> <255499.patch.646b6a141576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255499#discussion_r1330050515
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langid/default.nix b/pkgs/development/python-modules/langid/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "langid";
> +  version = "1.1.6";
> +  format = "setuptools";
> +
> +  src = fetchPypi { # use PyPi as source, github repository does not contain tags or release branches

FYI normally we write comments above the line they belong to
