From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.certauth: init at 1.3.0
Date: Thu, 02 Sep 2021 12:54:40 +0000
Message-ID: <136344.rc701053790@nixpkgs.nixlore.dev>
In-Reply-To: <136344.rc700601130@nixpkgs.nixlore.dev>
References: <136344@nixpkgs.nixlore.dev> <136344.rc700601130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136344#discussion_r701053790
X-GitHub-Login: Luflosi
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

Done in https://github.com/ikreymer/certauth/issues/15.
