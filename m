From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] python311Packages.dissect: 3.5 -> 3.6
Date: Sun, 28 May 2023 00:51:07 +0000
Message-ID: <234492.rc1208219660@nixpkgs.nixlore.dev>
In-Reply-To: <234492.patch.eba43ed0171f@nixpkgs.nixlore.dev>
References: <234492@nixpkgs.nixlore.dev> <234492.patch.eba43ed0171f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234492#discussion_r1208219660
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastavro/default.nix b/pkgs/development/python-modules/fastavro/default.nix
> @@ -1,8 +1,8 @@
> -{ buildPythonPackage
> +{ lib
> +, buildPythonPackage
>  , cython

please keep alphabetical order
