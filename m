From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] relpipe: init at 0.17.1
Date: Tue, 29 Dec 2020 03:00:57 +0000
Message-ID: <89787.rc549550728@nixpkgs.nixlore.dev>
In-Reply-To: <89787.patch.bbb1f4ac2f34@nixpkgs.nixlore.dev>
References: <89787@nixpkgs.nixlore.dev> <89787.patch.bbb1f4ac2f34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89787#discussion_r549550728
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/relpipe/default.nix b/pkgs/tools/text/relpipe/default.nix
> @@ -0,0 +1,188 @@
> +{ lib, stdenv, fetchhg, cmake, pkgconfig, installShellFiles, symlinkJoin,
> +  xercesc, libxmlxx, guile_2_2, unixODBC, python36, libjack2 }:

```suggestion
, xercesc, libxmlxx, guile_2_2, unixODBC, python36, libjack2 }:

```
