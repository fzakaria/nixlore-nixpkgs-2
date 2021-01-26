From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pomerium: init at 0.13.3
Date: Tue, 26 Jan 2021 09:00:11 +0000
Message-ID: <108745.rc564346833@nixpkgs.nixlore.dev>
In-Reply-To: <108745.patch.309e836c3348@nixpkgs.nixlore.dev>
References: <108745@nixpkgs.nixlore.dev> <108745.patch.309e836c3348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108745#discussion_r564346833
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/pomerium.nix b/nixos/modules/services/web-servers/pomerium.nix
> @@ -0,0 +1,131 @@
> [...]
> +        configuration reference</link> for more information about what to put
> +        here.
> +      '';
> +      default = {};
> +      type = format.type;
> +    };
> +
> +    secretsFile = mkOption {

With the use of DynamicUser in the systemd config, what would be the proper way to secure a secrets file on the local filesystem from other users?
