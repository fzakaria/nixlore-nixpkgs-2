From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma5 and i3, better integration of window managers and desktop managers
Date: Fri, 31 Dec 2021 20:11:15 +0000
Message-ID: <152986.c1003444947@nixpkgs.nixlore.dev>
In-Reply-To: <152986@nixpkgs.nixlore.dev>
References: <152986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152986#issuecomment-1003444947
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps add documentation explaining that one must add an `export KDEWM=${pkgs.i3-gaps}/bin/i3` to: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/display-managers/default.nix#L87

Something like
```
services.xserver.displayManager.sessionCommands = "export KDEWM=${pkgs.i3-gaps}/bin/i3";
```
