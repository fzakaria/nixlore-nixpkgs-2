From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.terraformpy
Date: Tue, 21 Dec 2021 02:14:26 +0000
Message-ID: <148084.rc772781835@nixpkgs.nixlore.dev>
In-Reply-To: <148084.rc766290593@nixpkgs.nixlore.dev>
References: <148084@nixpkgs.nixlore.dev> <148084.rc766290593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148084#discussion_r772781835
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/schematics/default.nix b/pkgs/development/python-modules/schematics/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace setup.py --replace "'mo_installer'," ""
> +  '';
> +
> +  checkPhase = ''
> +    pytest
> +  '';
> +

added
