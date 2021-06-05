From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mcstatus: 5.2.0 -> 6.0.0
Date: Sat, 05 Jun 2021 21:26:17 +0000
Message-ID: <125644.rc646037809@nixpkgs.nixlore.dev>
In-Reply-To: <125644.patch.466c28c81929@nixpkgs.nixlore.dev>
References: <125644@nixpkgs.nixlore.dev> <125644.patch.466c28c81929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125644#discussion_r646037809
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioguardian/default.nix b/pkgs/development/python-modules/aioguardian/default.nix
> @@ -27,7 +27,9 @@ buildPythonPackage rec {
>  
>    format = "pyproject";
>  
> -  nativeBuildInputs = [ poetry ];
> +  nativeBuildInputs = [
> +    poetry

Not poetry-core?
