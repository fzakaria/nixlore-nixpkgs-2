From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.rfcat: init at 1.9.5
Date: Wed, 03 Mar 2021 17:39:36 +0000
Message-ID: <114914.rc586634993@nixpkgs.nixlore.dev>
In-Reply-To: <114914.rc586406454@nixpkgs.nixlore.dev>
References: <114914@nixpkgs.nixlore.dev> <114914.rc586406454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114914#discussion_r586634993
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rfcat/default.nix b/pkgs/development/python-modules/rfcat/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    numpy
> +    pyserial
> +    pyusb
> +  ];
> +
> +  checkPhase = ''
> +    ${python.interpreter} tests/*.py
> +  '';

The package does not require it so for now I would just leave it out.
