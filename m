From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] owmods-cli: init at 0.10.0
Date: Wed, 19 Apr 2023 12:53:35 +0000
Message-ID: <226771.rc1171295287@nixpkgs.nixlore.dev>
In-Reply-To: <226771.rc1170783475@nixpkgs.nixlore.dev>
References: <226771@nixpkgs.nixlore.dev> <226771.rc1170783475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226771#discussion_r1171295287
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

Well, maintainers in this list are just referencing from here: https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix

tailhook does not seem to be a special option, I think it was just the example given for Rust packaging.

This list is just meant to be for Nixpkgs maintainers, so if you want to be a maintainer for this derivation in Nixpkgs, you can add yourself to the maintainer list and then reference that here.
