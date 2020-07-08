From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/jitsi-meet: init
Date: Wed, 08 Jul 2020 22:25:48 +0000
Message-ID: <92468.rc451858918@nixpkgs.nixlore.dev>
In-Reply-To: <92468.rc451794885@nixpkgs.nixlore.dev>
References: <92468@nixpkgs.nixlore.dev> <92468.rc451794885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92468#discussion_r451858918
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jicofo.nix b/nixos/modules/services/networking/jicofo.nix
> @@ -0,0 +1,152 @@
> [...]
> +        ${pkgs.jicofo}/bin/jicofo \
> +          --host=${cfg.xmppHost} \
> +          --domain=${if cfg.xmppDomain == null then cfg.xmppHost else cfg.xmppDomain} \
> +          --secret=$(cat ${cfg.componentPasswordFile}) \
> +          --user_name=${cfg.userName} \
> +          --user_domain=${cfg.userDomain} \
> +          --user_password=$(cat ${cfg.userPasswordFile})
> +      '';

Done.
