From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-synapse: Use improved user search
Date: Wed, 28 Dec 2022 17:05:19 +0000
Message-ID: <207283.rc1058481022@nixpkgs.nixlore.dev>
In-Reply-To: <207283.rc1058436592@nixpkgs.nixlore.dev>
References: <207283@nixpkgs.nixlore.dev> <207283.rc1058436592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207283#discussion_r1058481022
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyicu/default.nix b/pkgs/development/python-modules/pyicu/default.nix
> @@ -7,8 +7,9 @@
>  }:
>  
>  buildPythonPackage rec {
> -  pname = "PyICU";
> +  pname = "pyicu";

Oh yeah, didn't notice due to caching. Will push a fix in a minute.
