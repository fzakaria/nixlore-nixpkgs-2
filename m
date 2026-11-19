From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zfs: add exportOnShutdown option, set in installer
Date: Thu, 19 Nov 2026 04:47:59 +0000
Message-ID: <590221.rc4624446510@nixpkgs.nixlore.dev>
In-Reply-To: <590221.patch.ad52766345d7@nixpkgs.nixlore.dev>
References: <590221@nixpkgs.nixlore.dev> <590221.patch.ad52766345d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590221#discussion_r4624446510
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261119044759.Q6m-Bf04j_C13gH_mlBtNXqKfW0Z7diAoiyviiVDRvw@z>

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -382,6 +386,16 @@ in
>          '';
>        };
>  
> +      exportOnShutdown = lib.mkOption {
> +        type = lib.types.bool;
> +        default = false;

Debating whether this should be enabled by default…if so would do based on stateVersion.
