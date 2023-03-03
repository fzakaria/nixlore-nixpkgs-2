From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] volatility: 2.6.1 -> unstable-2020-12-12, fix the build
Date: Fri, 03 Mar 2023 17:41:22 +0000
Message-ID: <184782.rc1124809596@nixpkgs.nixlore.dev>
In-Reply-To: <184782.patch.835fda8ad8de@nixpkgs.nixlore.dev>
References: <184782@nixpkgs.nixlore.dev> <184782.patch.835fda8ad8de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184782#discussion_r1124809596
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python2-modules/openpyxl/default.nix b/pkgs/development/python2-modules/openpyxl/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  version = "2.6.4";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1qzjj8nwj4dn0mhq1j64f136afiqqb81lvqiikipz3g1g0b80lqx";
> +  };
> +
> +  checkInputs = [ pytest ];

Please use pytestCheckHook
