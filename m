From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/x11: refactor XKB options into a single attrset
Date: Thu, 12 Oct 2023 21:59:21 +0000
Message-ID: <259891.c1760428957@nixpkgs.nixlore.dev>
In-Reply-To: <259891@nixpkgs.nixlore.dev>
References: <259891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259891#issuecomment-1760428957
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixosTests.xfce` it's in nixpkgs, but `nixosTests.keymap` evals fine :thinking: 

```
> nixosTests.xfce.nodes.machine.services.xserver.xkb
error: The option 'nodes.machine.services.xserver.xkb' is used but not defined.
```


```
nix-repl> nixosTests.keymap.neo.nodes.machine.services.xserver.xkb
{ dir = "/nix/store/096yg7fc67py86w0bm6g7a32npgyh5ic-xkeyboard-config-2.39/etc/X11/xkb"; layout = "de"; model = "pc104"; options = "terminate:ctrl_alt_bksp"; variant = "neo"; }
```
