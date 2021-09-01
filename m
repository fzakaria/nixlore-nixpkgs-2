From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.certauth: init at 1.3.0
Date: Wed, 01 Sep 2021 21:55:55 +0000
Message-ID: <136344.rc700601130@nixpkgs.nixlore.dev>
In-Reply-To: <136344.patch.9c1c61ca7a02@nixpkgs.nixlore.dev>
References: <136344@nixpkgs.nixlore.dev> <136344.patch.9c1c61ca7a02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136344#discussion_r700601130
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/certauth/default.nix b/pkgs/development/python-modules/certauth/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "certauth";
> +  version = "1.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "ikreymer";
> +    repo = "certauth";
> +    rev = "ad2bae5d40a9e45519fc1f2cd7678174bbc55b3d"; # Repo has no git tags

It's usually worth opening an issue upstream and pointing out why this is useful.
