From: "larsr" <larsr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.torpy: init at 1.1.6
Date: Sun, 24 Jul 2022 20:27:00 +0000
Message-ID: <180229.rc928308293@nixpkgs.nixlore.dev>
In-Reply-To: <180229.rc922749946@nixpkgs.nixlore.dev>
References: <180229@nixpkgs.nixlore.dev> <180229.rc922749946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180229#discussion_r928308293
X-GitHub-Login: larsr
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

I pushed the suggested change (I removed pytest from propagatedBuildInputs).
