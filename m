From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] setuptoolsDepsVersionHook: init
Date: Thu, 28 Apr 2022 09:21:44 +0000
Message-ID: <170346.rc860673337@nixpkgs.nixlore.dev>
In-Reply-To: <170346.rc860210761@nixpkgs.nixlore.dev>
References: <170346@nixpkgs.nixlore.dev> <170346.rc860210761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170346#discussion_r860673337
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
> @@ -61,6 +61,16 @@ in rec {
>        };
>      } ./flit-build-hook.sh) {};
>  
> +  fixPythonDepsHook = callPackage ({ requirements-parser }:

yes, please. Or `pythonOlder` if it requires some newer version above 3.4.
