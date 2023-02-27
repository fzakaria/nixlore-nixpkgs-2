From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/opentracker: add declarative configuration
Date: Mon, 27 Feb 2023 23:26:33 +0000
Message-ID: <162013.rc1119418879@nixpkgs.nixlore.dev>
In-Reply-To: <162013.patch.24943bb3d6b0@nixpkgs.nixlore.dev>
References: <162013@nixpkgs.nixlore.dev> <162013.patch.24943bb3d6b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162013#discussion_r1119418879
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/opentracker.nix b/nixos/modules/services/torrent/opentracker.nix
> @@ -3,42 +3,237 @@
> [...]
> +        Configuration options for opentracker
> +        See <https://erdgeist.org/gitweb/opentracker/tree/opentracker.conf.sample> for all params
> +      '';
> +      default = {};
> +      example = literalExpression ''
> +        {
> +          "tracker.redirect_url" = "https://nixos.org/";
> +        }

This looks like a json style setting, why not use a json type for everything?
