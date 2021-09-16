From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mat2: 0.12.1 -> 0.12.2
Date: Thu, 16 Sep 2021 18:08:52 +0000
Message-ID: <138164.rc710358916@nixpkgs.nixlore.dev>
In-Reply-To: <138164.patch.5988f90d301b@nixpkgs.nixlore.dev>
References: <138164@nixpkgs.nixlore.dev> <138164.patch.5988f90d301b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138164#discussion_r710358916
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mat2/default.nix b/pkgs/development/python-modules/mat2/default.nix
> @@ -50,18 +50,6 @@ buildPythonPackage rec {
>      ./executable-name.patch
>      # hardcode path to mat2 executable
>      ./tests.patch
> -    # remove for next release
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
