From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python Package set updates
Date: Thu, 26 Aug 2021 22:16:33 +0000
Message-ID: <135832.rc697013566@nixpkgs.nixlore.dev>
In-Reply-To: <135832.rc696998198@nixpkgs.nixlore.dev>
References: <135832@nixpkgs.nixlore.dev> <135832.rc696998198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135832#discussion_r697013566
X-GitHub-Login: SuperSandro2000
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

The other ones should use slack-sdk which is at 3.10.1. I am for dropping this commit and changing the other packages to use slack-sdk if it is a drop in replacement.
