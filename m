From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Wed, 03 Aug 2022 14:10:41 +0000
Message-ID: <162484.rc936715206@nixpkgs.nixlore.dev>
In-Reply-To: <162484.rc892821942@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev> <162484.rc892821942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#discussion_r936715206
X-GitHub-Login: ckiee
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

It's a `''` string even though it could be a `"` string.
