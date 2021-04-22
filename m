From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gcsfs: init at 2021.04.0
Date: Thu, 22 Apr 2021 09:09:09 +0000
Message-ID: <120173.rc618222706@nixpkgs.nixlore.dev>
In-Reply-To: <120173.patch.d595069d0fb5@nixpkgs.nixlore.dev>
References: <120173@nixpkgs.nixlore.dev> <120173.patch.d595069d0fb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120173#discussion_r618222706
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fsspec/default.nix b/pkgs/development/python-modules/fsspec/default.nix
> @@ -33,6 +28,9 @@ buildPythonPackage rec {
>      # resolved in https://github.com/intake/filesystem_spec/issues/432 and
>      # can be enabled again from version 0.8.4
>      "test_pathobject"

Can this be removed?
