From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.uvicorn: 0.17.5 -> 0.17.6
Date: Thu, 26 May 2022 20:16:08 +0000
Message-ID: <174783.rc883039671@nixpkgs.nixlore.dev>
In-Reply-To: <174783.patch.58667dbd536b@nixpkgs.nixlore.dev>
References: <174783@nixpkgs.nixlore.dev> <174783.patch.58667dbd536b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174783#discussion_r883039671
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uvicorn/default.nix b/pkgs/development/python-modules/uvicorn/default.nix
> @@ -68,6 +68,7 @@ buildPythonPackage rec {
>  
>    meta = with lib; {
>      homepage = "https://www.uvicorn.org/";
> +    changelog = "https://github.com/encode/uvicorn/blob/${src.rev}/CHANGELOG.md";

Why the indirection and not just `version`? Oh well, it might be more spot on if it's a hash. :shrug:
