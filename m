From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.uvicorn: 0.17.5 -> 0.17.6
Date: Thu, 26 May 2022 20:20:47 +0000
Message-ID: <174783.rc883051018@nixpkgs.nixlore.dev>
In-Reply-To: <174783.rc883039671@nixpkgs.nixlore.dev>
References: <174783@nixpkgs.nixlore.dev> <174783.rc883039671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174783#discussion_r883051018
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uvicorn/default.nix b/pkgs/development/python-modules/uvicorn/default.nix
> @@ -68,6 +68,7 @@ buildPythonPackage rec {
>  
>    meta = with lib; {
>      homepage = "https://www.uvicorn.org/";
> +    changelog = "https://github.com/encode/uvicorn/blob/${src.rev}/CHANGELOG.md";

I've seen packages change from `"${version}"` to `"v${version}"`.
