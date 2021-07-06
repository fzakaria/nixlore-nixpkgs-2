From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.markupsafe: update pname
Date: Tue, 06 Jul 2021 12:56:59 +0000
Message-ID: <129128.rc664530030@nixpkgs.nixlore.dev>
In-Reply-To: <129128.patch.c5a562e8bd87@nixpkgs.nixlore.dev>
References: <129128@nixpkgs.nixlore.dev> <129128.patch.c5a562e8bd87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129128#discussion_r664530030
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

https://github.com/pallets/markupsafe/blob/main/setup.cfg#L2

I believe this is our reference.
