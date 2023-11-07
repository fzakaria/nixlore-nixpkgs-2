From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] home-assistant: custom components and lovelace modules
Date: Tue, 07 Nov 2023 22:40:54 +0000
Message-ID: <160346.rc1385683184@nixpkgs.nixlore.dev>
In-Reply-To: <160346.patch.f30192ae6ffb@nixpkgs.nixlore.dev>
References: <160346@nixpkgs.nixlore.dev> <160346.patch.f30192ae6ffb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160346#discussion_r1385683184
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -152,6 +154,21 @@ in {
> [...]
> +        with pkgs.home-assistant-custom-components; [
> +          prometheus-query
> +        ];
> +      '';
> +      description = lib.mdDoc ''
> +        List of custom component packages to install.
> +
> +        Available components can be found below <package>pkgs.home-assistant-custom-components</package>.

Not markdown
