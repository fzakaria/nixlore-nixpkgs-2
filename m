From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS: services.{openiscsi, target}, boot.iscsi-initiator: init
Date: Tue, 09 Mar 2021 20:55:12 +0000
Message-ID: <115590.rc590712446@nixpkgs.nixlore.dev>
In-Reply-To: <115590.patch.39b5040a4b2d@nixpkgs.nixlore.dev>
References: <115590@nixpkgs.nixlore.dev> <115590.patch.39b5040a4b2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115590#discussion_r590712446
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iscsi/initiator.nix b/nixos/modules/services/networking/iscsi/initiator.nix
> @@ -0,0 +1,59 @@
> [...]
> +      type = package;
> +      description = "openiscsi package to use";
> +      default = pkgs.openiscsi;
> +      defaultText = "pkgs.openiscsi";
> +    };
> +
> +    extraConfig = mkOption {
> +      type = str;

Do we maybe want to use lines here? I can never remember what's the difference and which one should be used when.
