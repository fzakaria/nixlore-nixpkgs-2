From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bx-python: 0.8.11 -> 0.8.12
Date: Tue, 30 Nov 2021 06:25:17 +0000
Message-ID: <147980.rc758967887@nixpkgs.nixlore.dev>
In-Reply-To: <147980.patch.a8cd0018cfd1@nixpkgs.nixlore.dev>
References: <147980@nixpkgs.nixlore.dev> <147980.patch.a8cd0018cfd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147980#discussion_r758967887
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bx-python/default.nix b/pkgs/development/python-modules/bx-python/default.nix
> @@ -3,14 +3,14 @@
>  
>  buildPythonPackage rec {
>    pname = "bx-python";
> -  version = "0.8.11";
> +  version = "0.8.12";
>    disabled = isPy27;

Could be changed to `pythonOlder "3.6"` now that bx-python has dropped Python 3.5 support.
