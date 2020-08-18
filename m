From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: added navidrome module
Date: Tue, 18 Aug 2020 15:16:06 +0000
Message-ID: <92621.rc472275780@nixpkgs.nixlore.dev>
In-Reply-To: <92621.rc459123409@nixpkgs.nixlore.dev>
References: <92621@nixpkgs.nixlore.dev> <92621.rc459123409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92621#discussion_r472275780
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/navidrome.nix b/nixos/modules/services/misc/navidrome.nix
> @@ -0,0 +1,116 @@
> [...]
> +
> +      group = mkOption {
> +        type = types.str;
> +        default = "navidrome";
> +        description = "Group account under which Navidrome runs.";
> +      };
> +
> +      musicFolderPermissions = mkOption {

Honestly I don't think it's necessary, I started writing this derivation from the `transmission` service since it's a software I use.
Now I'm removing it, it's simpler if one simply manually sets the correct permissions.
