From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Opening an editor window for replying to a message in Evolution mail reboots my machine
Date: Tue, 10 Aug 2021 21:47:34 +0000
Message-ID: <133414.c896335766@nixpkgs.nixlore.dev>
In-Reply-To: <133414@nixpkgs.nixlore.dev>
References: <133414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133414#issuecomment-896335766
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
# /etc/nixos/configuration.nix
{ config, pkgs, ... }:

{ # ...
  services = { # ...
    xserver = { # ...
      videoDrivers = [ "intel" "modesetting" ];
    };
  };
}
```
