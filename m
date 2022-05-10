From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ibis-framework: add extras-require to passthru
Date: Tue, 10 May 2022 14:46:34 +0000
Message-ID: <171375.rc869332347@nixpkgs.nixlore.dev>
In-Reply-To: <171375.patch.7bfe1e3b5294@nixpkgs.nixlore.dev>
References: <171375@nixpkgs.nixlore.dev> <171375.patch.7bfe1e3b5294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171375#discussion_r869332347
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ibis-framework/default.nix b/pkgs/development/python-modules/ibis-framework/default.nix
> @@ -136,12 +136,28 @@ buildPythonPackage rec {
> [...]
>    meta = with lib; {
>      description = "Productivity-centric Python Big Data Framework";
>      homepage = "https://github.com/ibis-project/ibis";
>      license = licenses.asl20;
>      maintainers = with maintainers; [ costrouc cpcloud ];
>    };
> +
> +  passthru = {

passthru goes right before meta.
