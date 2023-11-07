From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] home-assistant: custom components and lovelace modules
Date: Tue, 07 Nov 2023 21:57:53 +0000
Message-ID: <160346.rc1385634803@nixpkgs.nixlore.dev>
In-Reply-To: <160346.patch.f30192ae6ffb@nixpkgs.nixlore.dev>
References: <160346@nixpkgs.nixlore.dev> <160346.patch.f30192ae6ffb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160346#discussion_r1385634803
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -137,6 +152,24 @@ in {
> [...]
> +        ];
> +      '';
> +      description = lib.mdDoc ''
> +        List of custom lovelace card packages to load as lovelace resources.
> +
> +        Available cards can be found below <package>pkgs.home-assistant-custom-lovelace-modules</package>.
> +
> +        Automatic loading only works with lovelace in <literal>yaml</literal> mode.

Do these tags work with markdown? I think not.
