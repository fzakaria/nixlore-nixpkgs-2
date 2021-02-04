From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.srsly: 2.3.2 -> 2.4.0
Date: Thu, 04 Feb 2021 02:30:19 +0000
Message-ID: <111566.rc569898779@nixpkgs.nixlore.dev>
In-Reply-To: <111566.rc567844483@nixpkgs.nixlore.dev>
References: <111566@nixpkgs.nixlore.dev> <111566.rc567844483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111566#discussion_r569898779
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/srsly/default.nix b/pkgs/development/python-modules/srsly/default.nix
> @@ -12,17 +13,19 @@
> [...]
>  
>    nativeBuildInputs = [ cython ];
>  
> +  propagatedBuildInputs = [ catalogue ];
> +
>    checkInputs = [
>      mock
>      numpy

The tests fails because they've vendored ruamel_yaml and the cyaml test cannot find it? Odd.
