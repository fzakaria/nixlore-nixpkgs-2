From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS: services.{openiscsi, target}, boot.iscsi-initiator: init
Date: Wed, 10 Mar 2021 18:44:20 +0000
Message-ID: <115590.rc591778631@nixpkgs.nixlore.dev>
In-Reply-To: <115590.rc590717746@nixpkgs.nixlore.dev>
References: <115590@nixpkgs.nixlore.dev> <115590.rc590717746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115590#discussion_r591778631
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iscsi/target.nix b/nixos/modules/services/networking/iscsi/target.nix
> @@ -0,0 +1,63 @@
> [...]
> +        '';
> +      };
> +
> +      config = mkOption {
> +        type = attrs;
> +        default = {};
> +        description = ''
> +          Content of /etc/target/saveconfig.json

How did you come up with the data in the test?
