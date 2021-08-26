From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python Package set updates
Date: Thu, 26 Aug 2021 21:53:08 +0000
Message-ID: <135832.rc697002681@nixpkgs.nixlore.dev>
In-Reply-To: <135832.rc696998198@nixpkgs.nixlore.dev>
References: <135832@nixpkgs.nixlore.dev> <135832.rc696998198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135832#discussion_r697002681
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slackclient/default.nix b/pkgs/development/python-modules/slackclient/default.nix
> @@ -19,15 +19,15 @@
>  
>  buildPythonPackage rec {
>    pname = "slackclient";
> -  version = "2.9.3";
> +  version = "3.10.1";

There are other consumers, so if home-assistant needs it at 2.9.3 then it needs a pin.
