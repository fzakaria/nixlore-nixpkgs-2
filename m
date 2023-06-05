From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ankisyncd-rs: add package for anki-sync-server-rs
Date: Mon, 05 Jun 2023 06:38:55 +0000
Message-ID: <224366.rc1217588123@nixpkgs.nixlore.dev>
In-Reply-To: <224366.patch.fbe3e3b44e64@nixpkgs.nixlore.dev>
References: <224366@nixpkgs.nixlore.dev> <224366.patch.fbe3e3b44e64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224366#discussion_r1217588123
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ankisyncd.nix b/nixos/modules/services/misc/ankisyncd.nix
> @@ -9,22 +9,16 @@ let
> [...]
> -
> -      base_url = "/sync/";
> -      base_media_url = "/msync/";
>      };
> -  });
> +    paths.root_dir = stateDir;
> +    # encryption.ssl_enable / cert_file / key_file
> +  };

Perhaps be nice to have an RFC42-like settings attr for additional settings.
