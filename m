From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.energyflow: init at 1.3.2
Date: Sun, 25 Sep 2022 12:44:56 +0000
Message-ID: <192781.rc979402401@nixpkgs.nixlore.dev>
In-Reply-To: <192781.patch.ab6dd73dc6ad@nixpkgs.nixlore.dev>
References: <192781@nixpkgs.nixlore.dev> <192781.patch.ab6dd73dc6ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192781#discussion_r979402401
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wasserstein/default.nix b/pkgs/development/python-modules/wasserstein/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "dc95415bb91a3b6d04d06f11878fcfab56468311a4991da2488600f6abc7fd5b";
> +  };
> +
> +  propagatedBuildInputs = [
> +    numpy
> +    llvmPackages.openmp

Probably better kept in `buildInputs`.
