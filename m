From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gospider,pythonPackages.vcver,pythonPackages.pysvn,netease-music-tui: Small fixes
Date: Thu, 31 Dec 2020 01:32:52 +0000
Message-ID: <107990.rc550372408@nixpkgs.nixlore.dev>
In-Reply-To: <107990.rc550372262@nixpkgs.nixlore.dev>
References: <107990@nixpkgs.nixlore.dev> <107990.rc550372262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107990#discussion_r550372408
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysvn/default.nix b/pkgs/development/python-modules/pysvn/default.nix
> @@ -63,8 +63,6 @@ buildPythonPackage rec {
>      runHook postCheck
>    '';
>  
> -  pythonImportCheck = [ "pysvn" ];

If I mark it broken rabbitvcs does not build anymore and the package is very custom and I think our importsCheck simply does not work with the package. It also has a checkPhase so this should be fine.
