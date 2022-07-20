From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Wed, 20 Jul 2022 15:48:16 +0000
Message-ID: <162484.rc925772942@nixpkgs.nixlore.dev>
In-Reply-To: <162484.rc892821942@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev> <162484.rc892821942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#discussion_r925772942
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/keter/default.nix b/nixos/modules/services/web-servers/keter/default.nix
> @@ -0,0 +1,166 @@
> [...]
> +        Note that this module only support loading of webapps:
> +        Keep an old app running and swap the ports when the new one is booted.
> +    '';
> +
> +    keterRoot = lib.mkOption {
> +      type = lib.types.str;
> +      default = "/var/lib/keter";
> +      description = ''Mutable state folder for keter'';

I'm not sure what change you're looking for, but nixpkgs-fmt 1.2.0 doesn't do anything else to this file.
