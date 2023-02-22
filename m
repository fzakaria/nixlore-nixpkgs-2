From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.nianet: init at 1.1.4
Date: Wed, 22 Feb 2023 10:34:16 +0000
Message-ID: <206400.rc1114139637@nixpkgs.nixlore.dev>
In-Reply-To: <206400.patch.149cbebf93cb@nixpkgs.nixlore.dev>
References: <206400@nixpkgs.nixlore.dev> <206400.patch.149cbebf93cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206400#discussion_r1114139637
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nianet/default.nix b/pkgs/development/python-modules/nianet/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    numpy
> +    scikit-learn
> +    torch
> +  ];
> +
> +  # no serious tests | some tests are incorrect | skip for now
> +  # reported to the upstream
> +  #checkInputs = [

Those seem to be fine but small https://github.com/SasoPavlic/NiaNet/blob/main/tests/test_nianet.py
