From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME 41 starts in X11 by default
Date: Mon, 25 Oct 2021 18:46:31 +0000
Message-ID: <142882.c951206445@nixpkgs.nixlore.dev>
In-Reply-To: <142882@nixpkgs.nixlore.dev>
References: <142882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142882#issuecomment-951206445
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It always starts in Wayland mode for me. Could you try enabling debugging and checking if anything suspicious appears in the journal?

```nix
services.xserver.displayManager.gdm.debug = true;
services.xserver.desktopManager.gnome.debug = true;
```
