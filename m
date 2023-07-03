From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/x11: change the description of the display manager service
Date: Mon, 03 Jul 2023 21:37:50 +0000
Message-ID: <241320.rc1251295802@nixpkgs.nixlore.dev>
In-Reply-To: <241320.patch.b331b49342d8@nixpkgs.nixlore.dev>
References: <241320@nixpkgs.nixlore.dev> <241320.patch.b331b49342d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241320#discussion_r1251295802
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
> @@ -725,7 +725,7 @@ in
>      systemd.defaultUnit = mkIf cfg.autorun "graphical.target";
>  
>      systemd.services.display-manager =
> -      { description = "X11 Server";
> +      { description = "display manager";

I think these descriptions are typically capitalized. See `systemctl` output for examples. (I think I read so too in systemd documentation a while back, but I'm too lazy to locate the reference.)
