From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.sslyze: 3.1.0 -> 4.1.0
Date: Sat, 08 May 2021 16:52:28 +0000
Message-ID: <122175.rc628771889@nixpkgs.nixlore.dev>
In-Reply-To: <122175.rc628734426@nixpkgs.nixlore.dev>
References: <122175@nixpkgs.nixlore.dev> <122175.rc628734426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122175#discussion_r628771889
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nassl/default.nix b/pkgs/development/python-modules/nassl/default.nix
> @@ -108,6 +114,10 @@ buildPythonPackage rec {
>      invoke package.wheel
>    '';
>  
> +  doCheck = true;
> +
> +  pythonImportsCheck = [ "nassl" ];
> +
>    checkInputs = [ pytestCheckHook ];

Adapted.
