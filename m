From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{startx,xserver,sx}: make it possible to use both a gui dm
Date: Fri, 19 Nov 2021 16:45:12 +0000
Message-ID: <131416.c974232433@nixpkgs.nixlore.dev>
In-Reply-To: <131416@nixpkgs.nixlore.dev>
References: <131416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131416#issuecomment-974232433
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested
```
services.xserver = {
  enable = true;
  displayManager.startx.enable = true;
  displayManager.lightdm.enable = true;
  #displayManager.autoLogin = {
  #  user = "user";
  #  enable = true;
  #};
  desktopManager.gnome = {
    enable = true;
  };
  desktopManager.xfce = {
    enable = true;
  };
};
```
and they work
