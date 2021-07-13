From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remove va1entin as maintainer
Date: Tue, 13 Jul 2021 20:00:30 +0000
Message-ID: <130123.rc669069492@nixpkgs.nixlore.dev>
In-Reply-To: <130123.patch.55a60de2ac03@nixpkgs.nixlore.dev>
References: <130123@nixpkgs.nixlore.dev> <130123.patch.55a60de2ac03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130123#discussion_r669069492
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geographiclib/default.nix b/pkgs/development/python-modules/geographiclib/default.nix
> @@ -23,6 +23,5 @@ buildPythonPackage rec {
>      homepage = "https://geographiclib.sourceforge.io";
>      description = "Algorithms for geodesics (Karney, 2013) for solving the direct and inverse problems for an ellipsoid of revolution";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ va1entin ];

```suggestion
    maintainers = with maintainers; [ ];
```
Please leave this behind.
