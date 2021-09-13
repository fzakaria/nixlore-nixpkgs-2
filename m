From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.cliff: fix missing dependency, tests and adopt to openstack team
Date: Mon, 13 Sep 2021 14:40:15 +0000
Message-ID: <137557.rc707401732@nixpkgs.nixlore.dev>
In-Reply-To: <137557.patch.1efdeb8767c6@nixpkgs.nixlore.dev>
References: <137557@nixpkgs.nixlore.dev> <137557.patch.1efdeb8767c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137557#discussion_r707401732
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/autopage/default.nix b/pkgs/development/python-modules/autopage/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, buildPythonPackage, fetchPypi }:

Add: `, pytestCheckHook, fixtures`
