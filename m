From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.sslyze: 3.0.0 -> 3.1.0
Date: Fri, 04 Dec 2020 19:49:36 +0000
Message-ID: <105905.rc536341568@nixpkgs.nixlore.dev>
In-Reply-To: <105905.patch.1d1491380c81@nixpkgs.nixlore.dev>
References: <105905@nixpkgs.nixlore.dev> <105905.patch.1d1491380c81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105905#discussion_r536341568
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sslyze/default.nix b/pkgs/development/python-modules/sslyze/default.nix
> @@ -10,20 +10,15 @@
> [...]
>    };
> 
> -  patchPhase = ''
> -    substituteInPlace setup.py \
> -      --replace "cryptography>=2.6,<=2.9" "cryptography"
> -  '';
> -
>    checkInputs = [ pytest ];

Please use pytestCheckHook.
