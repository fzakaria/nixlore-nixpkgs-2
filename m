From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.rich: init at 8.0.0
Date: Mon, 12 Oct 2020 14:28:57 +0000
Message-ID: <100273.rc503334863@nixpkgs.nixlore.dev>
In-Reply-To: <100273.patch.d81c52bd167b@nixpkgs.nixlore.dev>
References: <100273@nixpkgs.nixlore.dev> <100273.patch.d81c52bd167b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100273#discussion_r503334863
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rich/default.nix b/pkgs/development/python-modules/rich/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    owner = "willmcgugan";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0hv27b22x7dbx1i7nzsd8y8fymmvdak2hcx9242jwk4c1a7jr151";
> +  };
> +
> +  postPatch = ''
> +   sed -i 's/setuptools.setup(name="rich")/setuptools.setup(name="rich", packages=setuptools.find_packages())/g' setup.py

indent is one space off
