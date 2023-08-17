From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.datefinder: init at 0.7.3
Date: Thu, 17 Aug 2023 13:12:34 +0000
Message-ID: <249552.rc1297203054@nixpkgs.nixlore.dev>
In-Reply-To: <249552.rc1296704312@nixpkgs.nixlore.dev>
References: <249552@nixpkgs.nixlore.dev> <249552.rc1296704312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249552#discussion_r1297203054
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datefinder/default.nix b/pkgs/development/python-modules/datefinder/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +, python-dateutil
> +, pytz
> +, regex
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "datefinder";
> +  version = "0.7.3";

Done!
