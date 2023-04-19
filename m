From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] owmods-cli: init at 0.10.0
Date: Wed, 19 Apr 2023 04:03:53 +0000
Message-ID: <226771.rc1170783475@nixpkgs.nixlore.dev>
In-Reply-To: <226771.patch.06e023e4cf8e@nixpkgs.nixlore.dev>
References: <226771@nixpkgs.nixlore.dev> <226771.patch.06e023e4cf8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226771#discussion_r1170783475
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/owmods-cli/default.nix b/pkgs/applications/misc/owmods-cli/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  meta = with lib; {
> +    description = "CLI version of the mod manager for Outer Wilds Mod Loader";
> +    homepage = "https://github.com/Bwc9876/ow-mod-man/tree/main/owmods_cli";
> +    downloadPage = "https://github.com/Bwc9876/ow-mod-man/releases/tag/cli_v${version}";
> +    changelog = "https://github.com/Bwc9876/ow-mod-man/releases/tag/cli_v${version}";
> +    mainProgram = "owmods";
> +    license = licenses.gpl3;
> +    maintainers = [ maintainers.tailhook ];

Is this what you meant to put for maintainer?
