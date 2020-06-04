From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.gast_0_2_2: init for tensorflow
Date: Thu, 04 Jun 2020 19:13:41 +0000
Message-ID: <89496.rc435491794@nixpkgs.nixlore.dev>
In-Reply-To: <89496.patch.32ea29b8a42b@nixpkgs.nixlore.dev>
References: <89496@nixpkgs.nixlore.dev> <89496.patch.32ea29b8a42b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89496#discussion_r435491794
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gast/0_2_2.nix b/pkgs/development/python-modules/gast/0_2_2.nix
> @@ -0,0 +1,16 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "gast";
> +  version =  "0.2.2";
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1w5dzdb3gpcfmd2s0b93d8gff40a1s41rv31458z14inb3s9v4zy";
> +  };
> +  checkInputs = [ astunparse ] ;

```suggestion
  checkInputs = [ astunparse ] ;

```
