From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] unbound refactor the unit & add systemd support
Date: Mon, 02 Nov 2020 12:27:51 +0000
Message-ID: <101218.rc515937337@nixpkgs.nixlore.dev>
In-Reply-To: <101218.rc515829961@nixpkgs.nixlore.dev>
References: <101218@nixpkgs.nixlore.dev> <101218.rc515829961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101218#discussion_r515937337
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -86,6 +91,28 @@ in
>          description = "Use and update root trust anchor for DNSSEC validation.";
>        };
>  
> +      localControlSocketPath = mkOption {
> +        default = null;
> +        # FIXME: What is the proper type here so users can specify strings,

Same but often my taste doesn't seem to follow what some in the community are pushing for.
