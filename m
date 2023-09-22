From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Android Studio Beta failed to start
Date: Fri, 22 Sep 2023 14:06:15 +0000
Message-ID: <256681.c1731484264@nixpkgs.nixlore.dev>
In-Reply-To: <256681@nixpkgs.nixlore.dev>
References: <256681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256681#issuecomment-1731484264
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

greetings,
unfortunately I am unable to reproduce the issue with neither beta or stable android studio

```
nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.54, NixOS, 23.11 (Tapir), 23.11.20230920.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(kirillvr): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

are you able to reproduce the issue in nixos-rebuild build-vm ?
