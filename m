From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.torpy: init at 1.1.6
Date: Sat, 16 Jul 2022 23:43:28 +0000
Message-ID: <180229.rc922749946@nixpkgs.nixlore.dev>
In-Reply-To: <180229.patch.d8c1d56cd474@nixpkgs.nixlore.dev>
References: <180229@nixpkgs.nixlore.dev> <180229.patch.d8c1d56cd474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180229#discussion_r922749946
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torpy/default.nix b/pkgs/development/python-modules/torpy/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    repo = "torpy";
> +    rev = "v${version}";
> +    sha256 = "sha256-Ni7GcpkxzAMtP4wBOFsi4KnxK+nC0XCZR/2Z/eS/C+w=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    cryptography
> +    pytest

```suggestion
```
