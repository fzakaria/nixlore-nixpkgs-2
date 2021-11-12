From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spoof-mac: init at unstable-2018-01-27
Date: Fri, 12 Nov 2021 16:51:08 +0000
Message-ID: <137071.rc748439303@nixpkgs.nixlore.dev>
In-Reply-To: <137071.patch.21cb9e808d03@nixpkgs.nixlore.dev>
References: <137071@nixpkgs.nixlore.dev> <137071.patch.21cb9e808d03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137071#discussion_r748439303
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/spoof-mac/default.nix b/pkgs/tools/networking/spoof-mac/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    rev = "2cfc796150ef48009e9b765fe733e37d82c901e0";
> +    sha256 = "sha256-Qiu0URjUyx8QDVQQUFGxPax0J80e2m4+bPJeqFoKxX8=";
> +  };
> +
> +  propagatedBuildInputs = [ docopt ];
> +
> +  # No tests
> +  doCheck = false;

Please add a pythonImportsCheck.
