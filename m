From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dbus: Clean up
Date: Thu, 17 Nov 2022 21:17:13 +0000
Message-ID: <201647.rc1025741125@nixpkgs.nixlore.dev>
In-Reply-To: <201647.rc1025569917@nixpkgs.nixlore.dev>
References: <201647@nixpkgs.nixlore.dev> <201647.rc1025569917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201647#discussion_r1025741125
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
> @@ -65,31 +63,13 @@ in
>          '';
>          default = "disabled";
>        };
> -
> -      socketActivated = mkOption {

IIRC we have some specific list or option for removed options; this declaration was home-brewed.
