From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obitools3: fix build on aarch64 + formatting
Date: Mon, 08 Nov 2021 06:55:02 +0000
Message-ID: <137636.rc744445560@nixpkgs.nixlore.dev>
In-Reply-To: <137636.rc741901664@nixpkgs.nixlore.dev>
References: <137636@nixpkgs.nixlore.dev> <137636.rc741901664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137636#discussion_r744445560
X-GitHub-Login: bzizou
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

https://github.com/NixOS/nixpkgs/pull/145034
