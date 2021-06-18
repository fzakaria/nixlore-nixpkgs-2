From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pecan: apply the patch for SQLAlchemy 1.4.x
Date: Fri, 18 Jun 2021 16:43:47 +0000
Message-ID: <127362.rc654563142@nixpkgs.nixlore.dev>
In-Reply-To: <127362.patch.a038f775183f@nixpkgs.nixlore.dev>
References: <127362@nixpkgs.nixlore.dev> <127362.patch.a038f775183f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127362#discussion_r654563142
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pecan/default.nix b/pkgs/development/python-modules/pecan/default.nix
> @@ -52,7 +61,8 @@ buildPythonPackage rec {
>  
>    meta = with lib; {
>      description = "Pecan";

Something like
```suggestion
    description = "WSGI object-dispatching web framework, designed to be lean and fast";
```
might be better. You decide what fits.
