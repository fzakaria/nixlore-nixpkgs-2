From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{startx,xserver,sx}: make it possible to use both a gui dm
Date: Tue, 16 Nov 2021 20:40:05 +0000
Message-ID: <131416.rc750644383@nixpkgs.nixlore.dev>
In-Reply-To: <131416.patch.670f5474b955@nixpkgs.nixlore.dev>
References: <131416@nixpkgs.nixlore.dev> <131416.patch.670f5474b955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131416#discussion_r750644383
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
> @@ -591,8 +591,23 @@ in
>        let dmconf = cfg.displayManager;
>            default = !(dmconf.gdm.enable
>                      || dmconf.sddm.enable

```suggestion
      let dmConf = cfg.displayManager;
          default = !(dmConf.gdm.enable
                    || dmConf.sddm.enable
```
