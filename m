From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galene: init at 0.2
Date: Fri, 15 Jan 2021 03:52:44 +0000
Message-ID: <109414.rc557846093@nixpkgs.nixlore.dev>
In-Reply-To: <109414.rc557816670@nixpkgs.nixlore.dev>
References: <109414@nixpkgs.nixlore.dev> <109414.rc557816670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109414#discussion_r557846093
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/galene.nix b/nixos/modules/services/web-apps/galene.nix
> @@ -0,0 +1,130 @@
> [...]
> +        example = "/var/lib/galene/groups";
> +        description = "Web server directory.";
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.galene = {

If the `.service` file is included right in the repository as a file we can directly utilize it in this module.
