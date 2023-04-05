From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.schemdraw: init at 0.16, add dependencies
Date: Wed, 05 Apr 2023 23:12:15 +0000
Message-ID: <222012.rc1159113295@nixpkgs.nixlore.dev>
In-Reply-To: <222012.patch.2b5351b24652@nixpkgs.nixlore.dev>
References: <222012@nixpkgs.nixlore.dev> <222012.patch.2b5351b24652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222012#discussion_r1159113295
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ziamath/default.nix b/pkgs/development/python-modules/ziamath/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  nativeCheckInputs = [
> +    pytest
> +    nbval
> +    latex2mathml
> +  ];
> +
> +  checkPhase = ''
> +    py.test --nbval-lax test

Please use pytestFlagsArray to supply nbval-lax
