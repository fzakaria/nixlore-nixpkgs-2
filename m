From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/quassel: add types
Date: Sun, 31 Jan 2021 14:06:19 +0000
Message-ID: <111429.rc567431459@nixpkgs.nixlore.dev>
In-Reply-To: <111429.patch.550aaa7e84fb@nixpkgs.nixlore.dev>
References: <111429@nixpkgs.nixlore.dev> <111429.patch.550aaa7e84fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111429#discussion_r567431459
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/quassel.nix b/nixos/modules/services/networking/quassel.nix
> @@ -62,13 +64,15 @@ in
>  
>        dataDir = mkOption {
>          default = "/home/${user}/.config/quassel-irc.org";
> +        type = types.str;

Shouldn't this be types.path?
