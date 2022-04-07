From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sage: post python-unstable/staging-next merge fixes
Date: Thu, 07 Apr 2022 17:19:27 +0000
Message-ID: <167679.rc845391262@nixpkgs.nixlore.dev>
In-Reply-To: <167679.r935427973@nixpkgs.nixlore.dev>
References: <167679@nixpkgs.nixlore.dev> <167679.r935427973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167679#discussion_r845391262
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

I don't agree with adding this. Sage is a large package with many dependencies. It's a huge step to go from networkx to sage.
