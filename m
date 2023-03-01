From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/opentracker: add declarative configuration
Date: Wed, 01 Mar 2023 10:16:10 +0000
Message-ID: <162013.rc1121468726@nixpkgs.nixlore.dev>
In-Reply-To: <162013.rc1119418879@nixpkgs.nixlore.dev>
References: <162013@nixpkgs.nixlore.dev> <162013.rc1119418879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162013#discussion_r1121468726
X-GitHub-Login: schnusch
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

Not really, it just key value pairs: <https://erdgeist.org/gitweb/opentracker/tree/opentracker.conf.sample>
