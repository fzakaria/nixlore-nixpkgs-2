From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.binwalk: 2.3.2 -> 27
Date: Mon, 13 Sep 2021 19:06:45 +0000
Message-ID: <137599.rc707606292@nixpkgs.nixlore.dev>
In-Reply-To: <137599.rc707033857@nixpkgs.nixlore.dev>
References: <137599@nixpkgs.nixlore.dev> <137599.rc707033857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137599#discussion_r707606292
X-GitHub-Login: jonringer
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

cc @FRidh how do you feel about adding a `--target latest` choice to the update script (and have it be the default). For the "_get_latest_version_github" logic, we can just use the date of release, and I think pypi has something similar.

Pypi has `upload_time`: https://pypi.org/pypi/flake8/json
