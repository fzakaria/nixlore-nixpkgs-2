From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/firefox: add more options
Date: Thu, 17 Nov 2022 21:14:40 +0000
Message-ID: <201033.rc1025739103@nixpkgs.nixlore.dev>
In-Reply-To: <201033.patch.7370fcf51783@nixpkgs.nixlore.dev>
References: <201033@nixpkgs.nixlore.dev> <201033.patch.7370fcf51783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201033#discussion_r1025739103
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/firefox.nix b/nixos/modules/programs/firefox.nix
> @@ -49,42 +51,106 @@ in {
> [...]
> +        `status` can be "default", "locked", "user" or "clear"
> +        - `"default"`: Read/Write: Settings appear as default even if factory default differs.
> +        - `"locked"`: Read-Only: Settings appear as default even if factory default differs.
> +        - `"user"`: Read/Write: Settings appear as changed if it differs from factory default.
> +        - `"clear"`: Read/Write: Value has no effect. Resets to factory defaults on each startup.
> +      '';
> +      type = types.enum [ "default" "locked" "user" "clear" ];
> +      default = "locked";

Normally we would order type, default and description but all other things are like this too, so whatever.
