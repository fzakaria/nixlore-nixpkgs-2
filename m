From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sage: post python-unstable/staging-next merge fixes
Date: Thu, 07 Apr 2022 18:21:42 +0000
Message-ID: <167679.rc845444515@nixpkgs.nixlore.dev>
In-Reply-To: <167679.rc845391262@nixpkgs.nixlore.dev>
References: <167679@nixpkgs.nixlore.dev> <167679.rc845391262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167679#discussion_r845444515
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/networkx/default.nix b/pkgs/development/python-modules/networkx/default.nix
> @@ -23,6 +24,10 @@ buildPythonPackage rec {
>      pytest
>    '';
>  
> +  passthru.tests = {
> +    inherit sage;

> It's OK if Sage breaks every once in a while, such is life for a project of this size. The only thing I would really like is to get a notification when a Hydra build fails in a branch, since breakage in `staging-next` is easy to miss.

Understandable, but that is a whole other issue to fix.
