From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mip: init at 1.13.0
Date: Tue, 14 Sep 2021 04:07:16 +0000
Message-ID: <128896.rc707892627@nixpkgs.nixlore.dev>
In-Reply-To: <128896.patch.550444d9b4cc@nixpkgs.nixlore.dev>
References: <128896@nixpkgs.nixlore.dev> <128896.patch.550444d9b4cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128896#discussion_r707892627
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mip/default.nix b/pkgs/development/python-modules/mip/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "mip";
> +  version = "1.13.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0ynczcabpxqwg797wscw1gck4wg574wc2zyp77qsas8jv7xb6b5j";
> +  };

Why not fetchFromGitHub and then run the test suite?
