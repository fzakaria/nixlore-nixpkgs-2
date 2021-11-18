From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rivalcfg: init at 4.3.0
Date: Thu, 18 Nov 2021 11:03:01 +0000
Message-ID: <142812.rc752132404@nixpkgs.nixlore.dev>
In-Reply-To: <142812.patch.4f8553a9a805@nixpkgs.nixlore.dev>
References: <142812@nixpkgs.nixlore.dev> <142812.patch.4f8553a9a805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142812#discussion_r752132404
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/rivalcfg/default.nix b/pkgs/misc/rivalcfg/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256:1jms1dc342cxhagbrnjq130zkw0gjqggx33iy44d4pnxrz873wgz";
> +  };
> +
> +  propagatedBuildInputs = [ hidapi setuptools ];
> +
> +  checkInputs = [ pytest ];
> +  checkPhase = "pytest";

Please use pytestCheckHook.
