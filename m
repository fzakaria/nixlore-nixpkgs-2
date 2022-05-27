From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.functorch: init at 0.1.1
Date: Fri, 27 May 2022 00:16:39 +0000
Message-ID: <174248.rc883179038@nixpkgs.nixlore.dev>
In-Reply-To: <174248.patch.4edbc05a5eb5@nixpkgs.nixlore.dev>
References: <174248@nixpkgs.nixlore.dev> <174248.patch.4edbc05a5eb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174248#discussion_r883179038
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/expecttest/default.nix b/pkgs/development/python-modules/expecttest/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    owner = "ezyang";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-5CnpVFSbf3FcAa06Y7atG8sxu8uevpfrliB2HuVcrx0=";
> +  };
> +
> +  buildInputs = [ poetry ];
> +

Missing pythonImportsCheck.
Can we run https://github.com/ezyang/expecttest/blob/main/test_expecttest.py ?
