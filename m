From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch: 1.8.1 -> 1.9.0
Date: Thu, 17 Jun 2021 03:02:59 +0000
Message-ID: <127094.rc653191040@nixpkgs.nixlore.dev>
In-Reply-To: <127094.patch.91bde9718faf@nixpkgs.nixlore.dev>
References: <127094@nixpkgs.nixlore.dev> <127094.patch.91bde9718faf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127094#discussion_r653191040
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -117,7 +117,7 @@ let
>  in buildPythonPackage rec {
>    pname = "pytorch";
>    # Don't forget to update pytorch-bin to the same version.

should we bump?
