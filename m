From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: plausible
Date: Sat, 11 Mar 2023 09:13:46 +0000
Message-ID: <220178.c1464867991@nixpkgs.nixlore.dev>
In-Reply-To: <220178@nixpkgs.nixlore.dev>
References: <220178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220178#issuecomment-1464867991
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey, thank you for working on this. Unfortunately, it does not seem to be working for me. Behaviour is as before. I ran `sudo nixos-rebuild test -I nixkpgs=<path to your repo> --fast` on your branch.
>
> ```
> Generated plausible app
> 
> > deploy
> > $(npm bin)/webpack --mode production
> 
> sh: line 1: Unknown: command not found
> error: builder for '/nix/store/37k02mm310ivaqd6qwbw4yzmkmspbfhy-plausible-1.4.4.drv' failed with exit code 127
> error: 1 dependencies of derivation '/nix/store/x6kpb1f2s9fnh1dwb4dwqz6nx59xgcp4-system-path.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/yavwz00wb2kwqnpi9500pxdg3dif1ajw-unit-script-plausible-start.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/ylpz6ac07m2i5m5g4g8w269jhx9k9hyw-dbus-1.drv' failed to build
> error: 2 dependencies of derivation '/nix/store/mdfaz03v1gimh9bzy5vy8i46vvx94mkw-unit-plausible.service.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/2f9ay8jxvymp9b17493k0ia3dmksr24w-unit-polkit.service.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/l1z686r0jqy1z5nyrahaf15qz1d2k1xd-unit-systemd-fsck-.service.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/086vnjxa9vwq6mxlnxf3jrk6q3l36bps-unit-dbus.service.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/hvd7qv09390gdjcrfmy5xqgvnp9i39ip-unit-dbus.service.drv' failed to build
> error: 4 dependencies of derivation '/nix/store/s30rh6fxrshzdyalmw3nkdlqip9ll73v-system-units.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/5dxyixf9zl5nghkfq6ra87rqy85a04zn-user-units.drv' failed to build
> error: 4 dependencies of derivation '/nix/store/7hiab3348fm7whi2jqjbbk52kv991gvm-etc.drv' failed to build
> error: 2 dependencies of derivation '/nix/store/rqqky25j3cq69s9mhk0d50lypmykn570-nixos-system-nix-22.11.2979.47c00341629.drv' failed to build
> ```
can you provide exact commands you used to get right version of nixpkgs, including full command for nixos-rebuild
