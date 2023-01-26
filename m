From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.edlib: init at 1.3.9
Date: Thu, 26 Jan 2023 19:20:42 +0000
Message-ID: <192695.rc1088249294@nixpkgs.nixlore.dev>
In-Reply-To: <192695.patch.cbb3c5763675@nixpkgs.nixlore.dev>
References: <192695@nixpkgs.nixlore.dev> <192695.patch.cbb3c5763675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192695#discussion_r1088249294
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/edlib/default.nix b/pkgs/development/python-modules/edlib/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  EDLIB_USE_CYTHON = 1;
> +
> +  nativeBuildInputs = [ cython ];
> +  buildInputs = [ edlib ];
> +
> +  checkPhase = ''
> +    runHook preCheck
> +    ${python.interpreter} test.py

pytest is not supported?
