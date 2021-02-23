From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pivy: fix build
Date: Tue, 23 Feb 2021 11:16:25 +0000
Message-ID: <114096.rc580952920@nixpkgs.nixlore.dev>
In-Reply-To: <114096.patch.5cc2d5097fc7@nixpkgs.nixlore.dev>
References: <114096@nixpkgs.nixlore.dev> <114096.patch.5cc2d5097fc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114096#discussion_r580952920
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pivy/default.nix b/pkgs/development/python-modules/pivy/default.nix
> @@ -11,6 +11,8 @@ buildPythonPackage rec {
>      sha256 = "0vids7sxk8w5vr73xdnf8xdci71a7syl6cd35aiisppbqyyfmykx";
>    };
>  
> +  dontUseCmakeConfigure = true;
> +
>    nativeBuildInputs = with pkgs; [
>      swig qmake cmake

You are sure that both cmake and qmake are required?
