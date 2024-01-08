From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xrdp: add support for audio
Date: Mon, 08 Jan 2024 19:45:17 +0000
Message-ID: <247256.rc1445249915@nixpkgs.nixlore.dev>
In-Reply-To: <247256.rc1444084890@nixpkgs.nixlore.dev>
References: <247256@nixpkgs.nixlore.dev> <247256.rc1444084890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247256#discussion_r1445249915
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/xrdp.nix b/nixos/modules/services/networking/xrdp.nix
> @@ -90,89 +99,110 @@ in
>          '';
>        };
>  
> -      confDir = mkOption {
> -        type = types.path;
> -        default = confDir;
> -        defaultText = literalMD "generated from configuration";
> -        description = lib.mdDoc "The location of the config files for xrdp.";

I added it back as a read only option, stuff should be altered with `extraConfDirCommands`
