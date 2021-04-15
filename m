From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.pysmartapp, python3Packages.pysmartthings, python3Packages.smhi, python3Packages.homeconnect
Date: Thu, 15 Apr 2021 19:49:02 +0000
Message-ID: <119555.rc614348368@nixpkgs.nixlore.dev>
In-Reply-To: <119555@nixpkgs.nixlore.dev>
References: <119555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119555#discussion_r614348368
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4849,6 +4849,14 @@ in {
> [...]
> +  smhi = callPackage ../development/python-modules/smhi { };
> +
> +  homeconnect = callPackage ../development/python-modules/homeconnect { };
> +
> +  pysmartapp = callPackage ../development/python-modules/pysmartapp { };
> +
> +  pysmartthings = callPackage ../development/python-modules/pysmartthings { };
> +

Please keep the file alphabetically ordered by adding new entry in their appropriate location.
