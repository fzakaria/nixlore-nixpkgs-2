From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hikari: init at 2.0.0.dev124
Date: Tue, 04 Jul 2023 21:04:30 +0000
Message-ID: <232557.rc1252358475@nixpkgs.nixlore.dev>
In-Reply-To: <232557.r1513405423@nixpkgs.nixlore.dev>
References: <232557@nixpkgs.nixlore.dev> <232557.r1513405423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232557#discussion_r1252358475
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hikari/README.md b/pkgs/development/python-modules/hikari/README.md
> @@ -0,0 +1,5 @@
> +# python3Packages.hikari
> +## Updating
> +The package build process requires a Git commit hash. This has been semi-automated by a script.

If the suggestion from the update.sh are implemented at least on my opinion we could remove the readme, as we are not giving any needed information here.

Updates for the package should be done by `nix-shell maintainers/scripts/update.nix --argstr package python3Packages.hikari` and with my suggestions that update.sh does all the handling
