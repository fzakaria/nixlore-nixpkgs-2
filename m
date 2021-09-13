From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.binwalk: 2.3.2 -> 27
Date: Mon, 13 Sep 2021 19:10:58 +0000
Message-ID: <137599.rc707608920@nixpkgs.nixlore.dev>
In-Reply-To: <137599.rc707033857@nixpkgs.nixlore.dev>
References: <137599@nixpkgs.nixlore.dev> <137599.rc707033857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137599#discussion_r707608920
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/binwalk/default.nix b/pkgs/development/python-modules/binwalk/default.nix
> @@ -22,13 +22,13 @@
>  
>  buildPythonPackage rec {
>    pname = "binwalk";
> -  version = "2.3.2";
> +  version = "27";

Don't use the date please, sometimes a release is newer but not the latest because it is unstable. You can use this: https://docs.github.com/en/rest/reference/repos#get-the-latest-release
