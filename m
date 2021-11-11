From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.striprtf: init at 0.0.15
Date: Thu, 11 Nov 2021 16:36:05 +0000
Message-ID: <143418.rc747651274@nixpkgs.nixlore.dev>
In-Reply-To: <143418.patch.ae3fc8b8d3fa@nixpkgs.nixlore.dev>
References: <143418@nixpkgs.nixlore.dev> <143418.patch.ae3fc8b8d3fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143418#discussion_r747651274
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/striprtf/default.nix b/pkgs/development/python-modules/striprtf/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  pname = "striprtf";
> +  version = "0.0.15";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1yvgnmds034z28mscff0amm0g47ni0753nshvrq2swdpipymiwz0";
> +  };
> +

@aanderse Please add a pythonImportsCheck. Does the package has any tests?
