From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.uproot: init at 4.0.8
Date: Thu, 27 May 2021 06:59:10 +0000
Message-ID: <124557.rc640339563@nixpkgs.nixlore.dev>
In-Reply-To: <124557.patch.fa0e4b7c418d@nixpkgs.nixlore.dev>
References: <124557@nixpkgs.nixlore.dev> <124557.patch.fa0e4b7c418d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124557#discussion_r640339563
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uproot/default.nix b/pkgs/development/python-modules/uproot/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  ];
> +  disabledTestPaths = [
> +    # tests that try to download files
> +    "tests/test_0066-fix-http-fallback-freeze.py"
> +    "tests/test_0088-read-with-http.py"
> +    "tests/test_0220-contiguous-byte-ranges-in-http.py"
> +  ];
> +

Add `pythonImportsCheck` as additional safeguard.
