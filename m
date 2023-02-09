From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pyarmor: init at version 7.7.4
Date: Thu, 09 Feb 2023 21:14:10 +0000
Message-ID: <210501.rc1102030593@nixpkgs.nixlore.dev>
In-Reply-To: <210501.patch.6e90cf3f1cad@nixpkgs.nixlore.dev>
References: <210501@nixpkgs.nixlore.dev> <210501.patch.6e90cf3f1cad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210501#discussion_r1102030593
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyarmor/default.nix b/pkgs/development/python-modules/pyarmor/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  format = "wheel";
> +
> +  src = fetchPypi {
> +    inherit pname version format;
> +    sha256 = "sha256-4p4rBWg5Ge5ypirbYC4h/A+TPwHVeq3m1+mNm3VjsIg=";
> +  };
> +
> +  # No tests in archive

Please fetch from github so that we can run the tests https://github.com/dashingsoft/pyarmor/tree/master/tests
