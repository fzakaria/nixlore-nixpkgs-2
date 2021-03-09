From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS: services.{openiscsi, target}, boot.iscsi-initiator: init
Date: Tue, 09 Mar 2021 20:59:19 +0000
Message-ID: <115590.rc590715066@nixpkgs.nixlore.dev>
In-Reply-To: <115590.rc590713857@nixpkgs.nixlore.dev>
References: <115590@nixpkgs.nixlore.dev> <115590.rc590713857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115590#discussion_r590715066
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iscsi/root-initiator.nix b/nixos/modules/services/networking/iscsi/root-initiator.nix
> @@ -0,0 +1,136 @@
> [...]
> +      example = "iqn.2020-08.org.linux-iscsi.targethost:example";
> +      type = nullOr str;
> +    };
> +
> +    loginAll = mkOption {
> +      description = ''
> +        Do not log into a specific target on the portal, but to all that we discover.
> +        This overrides setting target.

Oh, it is actually asserted. We could shorten the description then, if we wanted to.
