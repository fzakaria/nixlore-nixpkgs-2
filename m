From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lxd-image-server: init at 0.0.4
Date: Tue, 02 Nov 2021 05:16:22 +0000
Message-ID: <144174.rc740726029@nixpkgs.nixlore.dev>
In-Reply-To: <144174.patch.e7fd175e979f@nixpkgs.nixlore.dev>
References: <144174@nixpkgs.nixlore.dev> <144174.patch.e7fd175e979f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144174#discussion_r740726029
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/lxd-image-server.nix b/nixos/modules/services/networking/lxd-image-server.nix
> @@ -0,0 +1,140 @@
> [...]
> +        default = "";
> +      };
> +
> +      nginx = {
> +        enable = mkEnableOption "nginx";
> +        domain = mkOption {
> +          type = types.str;
> +        };

ofborg doesn't like that this option has no description

``
 warning: Option `services.lxd-image-server.nginx.domain\' has no description.", "trace: warning: Option `services.lxd-image-server.nginx.domain\' has no description.", "trace: warning: Option `services.lxd-image-server.nginx.domain\' has no description.", "trace: warning: Option `services.lxd-image-server.nginx.domain\' has no description."]
 ```
