From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.duct-py: init at 0.6.4
Date: Sun, 16 Jul 2023 12:12:00 +0000
Message-ID: <243696.rc1264672420@nixpkgs.nixlore.dev>
In-Reply-To: <243696.patch.d35ec011247a@nixpkgs.nixlore.dev>
References: <243696@nixpkgs.nixlore.dev> <243696.patch.d35ec011247a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243696#discussion_r1264672420
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3129,6 +3129,8 @@ self: super: with self; {
>  
>    duckduckgo-search = callPackage ../development/python-modules/duckduckgo-search { };
>  
> +  duct-py = callPackage ../development/python-modules/duct-py { };

Read the [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md) guide **before** marking the "_Fits CONTRIBUTING.md_" checkbox.

>
>   Format the commit messages in the following way:
>
>     (pkg-name | nixos/<module>): (from -> to | init at version | refactor | etc)
>
>     (Motivation for change. Link to release notes. Additional information.)
>
> For consistency, there should not be a period at the end of the commit message's summary line (the first line of the commit message).
>
> Examples:
>
>     nginx: init at 2.0.1
