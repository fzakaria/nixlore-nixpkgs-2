From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] home-assistant: custom components and lovelace modules
Date: Sun, 20 Feb 2022 17:41:05 +0000
Message-ID: <160346.rc810660175@nixpkgs.nixlore.dev>
In-Reply-To: <160346.patch.f30192ae6ffb@nixpkgs.nixlore.dev>
References: <160346@nixpkgs.nixlore.dev> <160346.patch.f30192ae6ffb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160346#discussion_r810660175
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -61,6 +62,26 @@ let
> [...]
> +
> +  # Create a directory that holds all lovelace modules
> +  customLovelaceModulesDir = pkgs.buildEnv {
> +    name = "home-assistant-custom-lovelace-modules";
> +    paths = cfg.customLovelaceModules;
> +  };
> +
> +  # Create parts of the lovelace config that references lovelave modules as resources

```suggestion
  # Create parts of the lovelace config that reference lovelace modules as resources
```
