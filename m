From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.protobuf: fix tests
Date: Wed, 18 Jan 2023 11:19:56 +0000
Message-ID: <210914.rc1073408581@nixpkgs.nixlore.dev>
In-Reply-To: <210914.patch.5b90cec99c7a@nixpkgs.nixlore.dev>
References: <210914@nixpkgs.nixlore.dev> <210914.patch.5b90cec99c7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210914#discussion_r1073408581
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/protobuf/default.nix b/pkgs/development/python-modules/protobuf/default.nix
> @@ -23,6 +25,15 @@ buildPythonPackage {
>  
>    sourceRoot = "source/python";
>  
> +  patches = lib.optionals (pythonAtLeast "3.11") [

Can this be made unconditional?
