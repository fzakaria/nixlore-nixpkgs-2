From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] camlboot: init unstable-2021-09-08
Date: Sun, 19 Sep 2021 21:50:31 +0000
Message-ID: <138519.rc711808246@nixpkgs.nixlore.dev>
In-Reply-To: <138519.rc711807812@nixpkgs.nixlore.dev>
References: <138519@nixpkgs.nixlore.dev> <138519.rc711807812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138519#discussion_r711808246
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ocaml/camlboot.nix b/pkgs/development/compilers/ocaml/camlboot.nix
> @@ -0,0 +1,57 @@
> [...]
> +  name = "camlboot";
> +
> +  src = fetchFromGitHub {
> +    owner = "ekdohibs";
> +    repo = "camlboot";
> +    rev = "b103dc52411d94c8df69bc8b7915dd43aa40f8e8";
> +    sha256 = "JFj9C1HqHpUgbq6cFvIfd6mOPy67s2C9ZPWMqsrB4d0=";
> +    fetchSubmodules = true;

The submodule needs some light patching, and lags a bit behind upstream ocaml development. I believe it's currently based on ocaml 4.07.
