From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/x11: refactor XKB options into a single attrset
Date: Thu, 12 Oct 2023 22:09:06 +0000
Message-ID: <259891.c1760441902@nixpkgs.nixlore.dev>
In-Reply-To: <259891@nixpkgs.nixlore.dev>
References: <259891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259891#issuecomment-1760441902
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> after adding `services.xserver.xkb.layout = "fr";` to `nixos/tests/xfce.nix`
> 
> ```
> nix-repl> nixosTests.xfce.nodes.machine.services.xserver.xkb
> { dir = "/nix/store/096yg7fc67py86w0bm6g7a32npgyh5ic-xkeyboard-config-2.39/etc/X11/xkb"; layout = "fr"; model = "pc104"; options = "terminate:ctrl_alt_bksp"; variant = ""; }
> ```

Cool; are you creating a PR or should I?
