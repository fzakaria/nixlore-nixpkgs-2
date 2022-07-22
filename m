From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dbx: 0.5.0
Date: Fri, 22 Jul 2022 16:48:13 +0000
Message-ID: <182217.rc927831768@nixpkgs.nixlore.dev>
In-Reply-To: <182217.rc925802740@nixpkgs.nixlore.dev>
References: <182217@nixpkgs.nixlore.dev> <182217.rc925802740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182217#discussion_r927831768
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3432,6 +3432,8 @@ with pkgs;
>  
>    dbus-broker = callPackage ../os-specific/linux/dbus-broker { };
>  
> +  dbx = python3Packages.callPackage ../development/python-modules/dbx { };

I've moved it to pythonPackages, so that it's like `databrick-cli` ([package source](https://github.com/NixOS/nixpkgs/blob/nixos-22.05/pkgs/development/python-modules/databricks-cli)). Which is exposed there as well:
https://github.com/NixOS/nixpkgs/blob/f694521d9865680f2d7af6045b28162b17c84444/pkgs/top-level/python-packages.nix#L2125
Let me know if that's ok.
