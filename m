From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix/update python3Packages.skyfield/assay
Date: Thu, 11 May 2023 11:16:21 +0000
Message-ID: <231267.rc1191013757@nixpkgs.nixlore.dev>
In-Reply-To: <231267.patch.2dace638c971@nixpkgs.nixlore.dev>
References: <231267@nixpkgs.nixlore.dev> <231267.patch.2dace638c971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231267#discussion_r1191013757
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/assay/default.nix b/pkgs/development/python-modules/assay/default.nix
> @@ -18,5 +18,6 @@ buildPythonPackage rec {
>      description = "Attempt to write a Python testing framework I can actually stand";
>      license = licenses.mit;
>      maintainers = with maintainers; [ zane ];
> +    broken = lib.versionAtLeast python.version "3.11";

Please use ``broken = pythonAtLeast "3.11";``
