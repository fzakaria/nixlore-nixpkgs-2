From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gospider,pythonPackages.vcver,pythonPackages.pysvn,netease-music-tui: Small fixes
Date: Thu, 31 Dec 2020 01:39:44 +0000
Message-ID: <107990.rc550373332@nixpkgs.nixlore.dev>
In-Reply-To: <107990.rc550372262@nixpkgs.nixlore.dev>
References: <107990@nixpkgs.nixlore.dev> <107990.rc550372262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107990#discussion_r550373332
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysvn/default.nix b/pkgs/development/python-modules/pysvn/default.nix
> @@ -63,8 +63,6 @@ buildPythonPackage rec {
>      runHook postCheck
>    '';
>  
> -  pythonImportCheck = [ "pysvn" ];

RabbitVCS also does `import pysvn`, so I'm not sure why it would work for them, when it doesn't work for us.
