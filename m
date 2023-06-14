From: "fwc" <fwc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] enochecker-test: init at 0.9.0
Date: Wed, 14 Jun 2023 16:53:32 +0000
Message-ID: <237770.rc1229915544@nixpkgs.nixlore.dev>
In-Reply-To: <237770.rc1229865851@nixpkgs.nixlore.dev>
References: <237770@nixpkgs.nixlore.dev> <237770.rc1229865851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237770#discussion_r1229915544
X-GitHub-Login: fwc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/enochecker_core/default.nix b/pkgs/development/python-modules/enochecker_core/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-N41p2XRCp55rcPXLpA4rPIARsva/dQzK8qafjzXtavI=";
> +  };
> +

done. Thanks for hinting at `pythonImportsCheck` :)
