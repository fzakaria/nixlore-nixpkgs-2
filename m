From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mcstatus: 5.2.0 -> 6.0.0
Date: Sun, 06 Jun 2021 08:01:44 +0000
Message-ID: <125644.rc646093237@nixpkgs.nixlore.dev>
In-Reply-To: <125644.rc646037809@nixpkgs.nixlore.dev>
References: <125644@nixpkgs.nixlore.dev> <125644.rc646037809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125644#discussion_r646093237
X-GitHub-Login: fabaff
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

Not at the moment. The build backend was changed already but the list of requirements is not up-to-date.

https://github.com/bachya/aioguardian/pull/67
