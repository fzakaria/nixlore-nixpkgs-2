From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next 2021-12-25
Date: Wed, 05 Jan 2022 20:25:11 +0000
Message-ID: <152145.rc779114269@nixpkgs.nixlore.dev>
In-Reply-To: <152145.rc778901474@nixpkgs.nixlore.dev>
References: <152145@nixpkgs.nixlore.dev> <152145.rc778901474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152145#discussion_r779114269
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/subunit/default.nix b/pkgs/development/python-modules/subunit/default.nix
> @@ -24,7 +24,7 @@ buildPythonPackage {
>    checkInputs = [ testscenarios hypothesis fixtures pytest ];
>  
>    # requires unittest2, which no longer supported in 3.10
> -  doCheck = pythonOlder "3.10";
> +  doCheck = pythonAtLeast "3.10";

I accidently pushed, when I meant to do a build of the package. But yea, I shouldn't be doing stabilization while tired....
