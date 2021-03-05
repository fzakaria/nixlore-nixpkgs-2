From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.qiskit: 0.23.5 -> 0.24.0
Date: Fri, 05 Mar 2021 23:07:21 +0000
Message-ID: <115211.rc588775430@nixpkgs.nixlore.dev>
In-Reply-To: <115211.patch.302cafc29d3b@nixpkgs.nixlore.dev>
References: <115211@nixpkgs.nixlore.dev> <115211.patch.302cafc29d3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115211#discussion_r588775430
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiskit-aer/default.nix b/pkgs/development/python-modules/qiskit-aer/default.nix
> @@ -64,9 +65,8 @@ buildPythonPackage rec {
>      substituteInPlace setup.py --replace "'cmake!=3.17,!=3.17.0'," ""
>    '';
>  
> -  preBuild = ''
> -    export DISABLE_CONAN=1
> -  '';
> +  # Disable using conan for build
> +  DISABLE_CONAN = 1;

exporting is actually prefered.
