From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gospider,pythonPackages.vcver,pythonPackages.pysvn,netease-music-tui: Small fixes
Date: Thu, 31 Dec 2020 01:31:34 +0000
Message-ID: <107990.rc550372262@nixpkgs.nixlore.dev>
In-Reply-To: <107990.patch.5b3e787c4e4c@nixpkgs.nixlore.dev>
References: <107990@nixpkgs.nixlore.dev> <107990.patch.5b3e787c4e4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107990#discussion_r550372262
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

I'm not sure how removing it is considered a fix. Can you explain?
