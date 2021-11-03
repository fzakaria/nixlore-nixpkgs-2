From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obitools3: fix build on aarch64 + formatting
Date: Wed, 03 Nov 2021 12:47:35 +0000
Message-ID: <137636.rc741901664@nixpkgs.nixlore.dev>
In-Reply-To: <137636.patch.0d9ec2d3f048@nixpkgs.nixlore.dev>
References: <137636@nixpkgs.nixlore.dev> <137636.patch.0d9ec2d3f048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137636#discussion_r741901664
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/obitools/obitools3.nix b/pkgs/applications/science/biology/obitools/obitools3.nix
> @@ -13,15 +9,20 @@ pythonPackages.buildPythonApplication rec {
>      sha256 = "1x7a0nrr9agg1pfgq8i1j8r1p6c0jpyxsv196ylix1dd2iivmas1";
>    };
>  
> +  disabled = python3Packages.pythonOlder "3.5";
> +

This can be safely removed. python3 points to 3.9 right now.
