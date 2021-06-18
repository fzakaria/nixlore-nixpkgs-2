From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcfun: init at 2.1.1
Date: Fri, 18 Jun 2021 18:10:30 +0000
Message-ID: <127378.rc654605070@nixpkgs.nixlore.dev>
In-Reply-To: <127378.patch.ec92453a3487@nixpkgs.nixlore.dev>
References: <127378@nixpkgs.nixlore.dev> <127378.patch.ec92453a3487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127378#discussion_r654605070
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/chemistry/xcfun/default.nix b/pkgs/development/libraries/science/chemistry/xcfun/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +let
> +  python = python3.withPackages (p: with p; [ pybind11 ]);
> +
> +in stdenv.mkDerivation rec {
> +  pname = "xcfun";
> +  version = "2.1.1";
> +

```suggestion

  src = fetchFromGitHub  {
    owner = "dftlibs";
    repo = pname;
    rev = "v${version}";
    sha256= "1bj70cnhbh6ziy02x988wwl7cbwaq17ld7qwhswqkgnnx8rpgxid";
  };

```
