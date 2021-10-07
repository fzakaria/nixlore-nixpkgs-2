From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.mypy-zope: init 0.3.2
Date: Thu, 07 Oct 2021 19:15:00 +0000
Message-ID: <140627.rc724462421@nixpkgs.nixlore.dev>
In-Reply-To: <140627.rc724459314@nixpkgs.nixlore.dev>
References: <140627@nixpkgs.nixlore.dev> <140627.rc724459314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140627#discussion_r724462421
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygmars/default.nix b/pkgs/development/python-modules/pygmars/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "49b0169fe05233db19997ec94474cbf4c5369095523416e85c9a0317f8b22c85";
> +  };
> +
> +  dontConfigure = true;
> +
> +  buildInputs = [

Edit: You are right again. Replaced with `nativeBuildInputs`.
