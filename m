From: "notmysegv" <notmysegv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnomeExtensions.tophat not working
Date: Wed, 09 Nov 2022 08:58:54 +0000
Message-ID: <194524.c1308426097@nixpkgs.nixlore.dev>
In-Reply-To: <194524@nixpkgs.nixlore.dev>
References: <194524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194524#issuecomment-1308426097
X-GitHub-Login: notmysegv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following addition to my `configuration.nix` has worked for me on Xorg, but not on Wayland:

```
services.xserver.desktopManager.gnome.sessionPath = [ 
  pkgs.libgtop
];
```
(via https://github.com/NixOS/nixpkgs/issues/30022#issuecomment-334570296)
