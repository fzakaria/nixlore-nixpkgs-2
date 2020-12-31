From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gospider,pythonPackages.vcver,pythonPackages.pysvn,netease-music-tui: Small fixes
Date: Thu, 31 Dec 2020 04:36:12 +0000
Message-ID: <107990.rc550394505@nixpkgs.nixlore.dev>
In-Reply-To: <107990.rc550372262@nixpkgs.nixlore.dev>
References: <107990@nixpkgs.nixlore.dev> <107990.rc550372262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107990#discussion_r550394505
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

importing it in a python interpreter works but ``pythonImportCheck`` does not. I have no idea why but I guess that the package is not packaged in a standard way.
