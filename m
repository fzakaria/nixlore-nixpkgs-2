From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pikepdf: 2.12.2 -> 2.16.1 fixes #132394
Date: Thu, 05 Aug 2021 07:30:36 +0000
Message-ID: <132459.rc683200633@nixpkgs.nixlore.dev>
In-Reply-To: <132459.patch.8508cada6d4c@nixpkgs.nixlore.dev>
References: <132459@nixpkgs.nixlore.dev> <132459.patch.8508cada6d4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132459#discussion_r683200633
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pikepdf/default.nix b/pkgs/development/python-modules/pikepdf/default.nix
> @@ -24,12 +24,12 @@
>  
>  buildPythonPackage rec {
>    pname = "pikepdf";
> -  version = "2.12.2";
> +  version = "2.16.1";
>    disabled = ! isPy3k;

This should be updated to use pythonOlder
