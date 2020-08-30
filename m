From: "kfollesdal" <kfollesdal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] databricks-connect: init at 7.1.0
Date: Sun, 30 Aug 2020 14:37:01 +0000
Message-ID: <96638.rc479777716@nixpkgs.nixlore.dev>
In-Reply-To: <96638.rc479703773@nixpkgs.nixlore.dev>
References: <96638@nixpkgs.nixlore.dev> <96638.rc479703773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96638#discussion_r479777716
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -653,6 +653,8 @@ in {
>  
>    databricks-cli = callPackage ../development/python-modules/databricks-cli { };
>  
> +  databricks-connect = callPackage ../development/python-modules/databricks-connect { };

What is the reason for this change?

I have added your suggestion (see commit 44e9626), but had to edit databricks-connect/default.nix to avoid the following build error:
`error: anonymous function at /home/kristoffer/Desktop/tmp/nixpkgs/pkgs/development/python-modules/databricks-connect/default.nix:1:1 called with unexpected argument 'jdk', at /home/kristoffer/Desktop/tmp/nixpkgs/lib/customisation.nix:69:16`
