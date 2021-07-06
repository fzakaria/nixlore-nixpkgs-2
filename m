From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.markupsafe: update pname
Date: Tue, 06 Jul 2021 13:36:28 +0000
Message-ID: <129128.rc664562246@nixpkgs.nixlore.dev>
In-Reply-To: <129128.rc664530030@nixpkgs.nixlore.dev>
References: <129128@nixpkgs.nixlore.dev> <129128.rc664530030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129128#discussion_r664562246
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/markupsafe/default.nix b/pkgs/development/python-modules/markupsafe/default.nix
> @@ -6,24 +6,26 @@
>  }:
>  
>  buildPythonPackage rec {
> -  pname = "MarkupSafe";
> +  pname = "markupsafe";

For the capitalization of the pname we use the name attribute from the setup.py/cfg metadata AFAIK.
