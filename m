From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/looking-glass: init module
Date: Mon, 05 Jul 2021 20:08:19 +0000
Message-ID: <129282.rc664111758@nixpkgs.nixlore.dev>
In-Reply-To: <129282@nixpkgs.nixlore.dev>
References: <129282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129282#discussion_r664111758
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/looking-glass.nix b/nixos/modules/programs/looking-glass.nix
> @@ -0,0 +1,401 @@
> [...]
> +      permissions = mkOption {
> +        type = types.str;
> +        description = "Permission bits for shared memory file";
> +        default = "0660";
> +      };
> +    };
> +
> +    config = {

This should be using a freeform module with `pkgs.formats.ini`.

See <https://nixos.org/manual/nixos/stable/index.html#sec-freeform-modules>, <https://nixos.org/manual/nixos/stable/index.html#sec-settings-nix-representable>
