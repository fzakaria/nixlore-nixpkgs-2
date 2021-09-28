From: "antoinerg" <antoinerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.dash*: bump
Date: Tue, 28 Sep 2021 16:31:07 +0000
Message-ID: <139778.rc717753742@nixpkgs.nixlore.dev>
In-Reply-To: <139778.rc717739903@nixpkgs.nixlore.dev>
References: <139778@nixpkgs.nixlore.dev> <139778.rc717739903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139778#discussion_r717753742
X-GitHub-Login: antoinerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dash/default.nix b/pkgs/development/python-modules/dash/default.nix
> @@ -47,6 +49,8 @@ buildPythonPackage rec {
>        tests/unit/dash/
>    '';
>  
> +  doCheck = true;
> +

Thanks for the quick review @SuperSandro2000 !

Hopefully, commit https://github.com/NixOS/nixpkgs/pull/139778/commits/69ba6afac1e9ebf4a6525e0b5649573b60fa1200 addresses those concerns.
