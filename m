From: "mschuwalow" <mschuwalow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jep: init at 3.9.1
Date: Wed, 09 Jun 2021 14:08:35 +0000
Message-ID: <124184.rc648342467@nixpkgs.nixlore.dev>
In-Reply-To: <124184.rc648293038@nixpkgs.nixlore.dev>
References: <124184@nixpkgs.nixlore.dev> <124184.rc648293038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124184#discussion_r648342467
X-GitHub-Login: mschuwalow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jep/default.nix b/pkgs/development/python-modules/jep/default.nix
> @@ -0,0 +1,42 @@
> +{ lib, python, fetchPypi, buildPythonPackage, numpy, jre, numpySupport ? true }:

Their build conditionally builds some modules depending on whether numpy is present or not, which is why I think it makes sense to expose this option.
