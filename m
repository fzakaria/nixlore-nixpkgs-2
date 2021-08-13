From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncoid: add global and per-dataset permissions options
Date: Fri, 13 Aug 2021 21:37:52 +0000
Message-ID: <133716.rc688792617@nixpkgs.nixlore.dev>
In-Reply-To: <133716.patch.6802eb424137@nixpkgs.nixlore.dev>
References: <133716@nixpkgs.nixlore.dev> <133716.patch.6802eb424137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133716#discussion_r688792617
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
> @@ -222,12 +269,12 @@ in
>              serviceConfig = {
>                ExecStartPre =
>                  # Permissions snapshot and destroy are in case --no-sync-snap is not used

Those two comments should me moved next to the option.
