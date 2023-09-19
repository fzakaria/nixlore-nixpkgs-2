From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] python3Packages.flitBuildHook: remove
Date: Tue, 19 Sep 2023 13:13:19 +0000
Message-ID: <254309.rc1330105361@nixpkgs.nixlore.dev>
In-Reply-To: <254309.patch.ebeac39db776@nixpkgs.nixlore.dev>
References: <254309@nixpkgs.nixlore.dev> <254309.patch.ebeac39db776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254309#discussion_r1330105361
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-cid/default.nix b/pkgs/development/python-modules/pytest-cid/default.nix
> @@ -25,6 +26,10 @@ buildPythonPackage rec {
>        --replace "pytest >= 5.0, < 7.0" "pytest >= 5.0"
>    '';
> 
> +  nativeBuildInputs = [
> +    flit

same here, why not use flit-core?
