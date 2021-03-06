From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.ge25519: init at 0.2.0
Date: Sat, 06 Mar 2021 17:08:45 +0000
Message-ID: <114980.rc588905670@nixpkgs.nixlore.dev>
In-Reply-To: <114980.rc586428025@nixpkgs.nixlore.dev>
References: <114980@nixpkgs.nixlore.dev> <114980.rc586428025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114980#discussion_r588905670
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fountains/default.nix b/pkgs/development/python-modules/fountains/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  # There are no tests at the moment only the requirement in tests_require
> +  postPatch = ''
> +    sed -i "/tests_require=["nose"],/d" setup.py
> +  '';
> +
> +  doCheck = false;
> +  pythonImportsCheck = [ "parts" ];

Thanks, update.
