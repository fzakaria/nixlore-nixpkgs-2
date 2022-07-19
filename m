From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.plantuml: init at 0.3.0
Date: Tue, 19 Jul 2022 06:21:39 +0000
Message-ID: <179334.rc924102988@nixpkgs.nixlore.dev>
In-Reply-To: <179334.patch.d7af5642a884@nixpkgs.nixlore.dev>
References: <179334@nixpkgs.nixlore.dev> <179334.patch.d7af5642a884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179334#discussion_r924102988
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6703,6 +6703,8 @@ in {
>  
>    plaid-python = callPackage ../development/python-modules/plaid-python { };
>  
> +  plantuml = callPackage ../development/python-modules/plantuml { };
> +
>    plaster = callPackage ../development/python-modules/plaster { };

Looks like you'll need to update `master` and rebase, it looks like there is a conflict in this part.
