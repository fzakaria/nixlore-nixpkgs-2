From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add per-user groups by default
Date: Sun, 02 Apr 2023 17:42:59 +0000
Message-ID: <199705.rc1155349898@nixpkgs.nixlore.dev>
In-Reply-To: <199705.rc1015660414@nixpkgs.nixlore.dev>
References: <199705@nixpkgs.nixlore.dev> <199705.rc1015660414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199705#discussion_r1155349898
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -555,31 +562,35 @@ in {
> [...]
> +        lp.gid = ids.gids.lp;
> +        cdrom.gid = ids.gids.cdrom;
> +        tape.gid = ids.gids.tape;
> +        audio.gid = ids.gids.audio;
> +        video.gid = ids.gids.video;
> +        dialout.gid = ids.gids.dialout;
> +        nogroup.gid = ids.gids.nogroup;
> +        users.gid = ids.gids.users;

If we intend to eventually remove it, a comment for future readers may be in order.
