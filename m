From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE partition manager does not work
Date: Thu, 03 Nov 2022 21:16:34 +0000
Message-ID: <196280.c1302673200@nixpkgs.nixlore.dev>
In-Reply-To: <196280@nixpkgs.nixlore.dev>
References: <196280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196280#issuecomment-1302673200
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It requires the following:

```nix
services.dbus.packages = [ pkgs.libsForQt5.kpmcore ];
environment.systemPackages = [ pkgs.libsForQt5.kpmcore pkgs.partition-manager ];
```

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/partition-manager.nix#L15-L17
