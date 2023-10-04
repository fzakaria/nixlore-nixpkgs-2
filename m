From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-stage-1: Default to full systemd build.
Date: Wed, 04 Oct 2023 08:20:55 +0000
Message-ID: <258920.rc1345397768@nixpkgs.nixlore.dev>
In-Reply-To: <258920.rc1345374039@nixpkgs.nixlore.dev>
References: <258920@nixpkgs.nixlore.dev> <258920.rc1345374039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258920#discussion_r1345397768
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1743,6 +1743,8 @@ mapAliases ({
>    syncthing-cli = syncthing; # Added 2021-04-06
>    synology-drive = throw "synology-drive has been superseded by synology-drive-client"; # Added 2021-11-26
>    system_config_printer = throw "'system_config_printer' has been renamed to/replaced by 'system-config-printer'"; # Converted to throw 2022-02-22
> +  systemdStage1 = systemd;
> +  systemdStage1Network = systemd;

Fair enough.
