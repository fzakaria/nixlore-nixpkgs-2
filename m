From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hyprland: init
Date: Wed, 05 Apr 2023 07:23:51 +0000
Message-ID: <221730.c1497040097@nixpkgs.nixlore.dev>
In-Reply-To: <221730@nixpkgs.nixlore.dev>
References: <221730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221730#issuecomment-1497040097
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm sorry if this is not the right place for it but could you add an analogue for `programs.sway.extraPackages`? I find this useful for having a more easy to read `configuration.nix`.

We actually had that implemented in the upstream module, but we removed it. There's no point in having another option that is basically `environment.systemPackages` :man_shrugging:.

> Would something like `programs.sway.wrapperFeatures.gtk`be useful for hyprland as well?

I don't know what exactly it does in sway, but I haven't needed anything for GTK programs to work properly. Just `dbus-update-activation-environment` in the config file and it works fine.
