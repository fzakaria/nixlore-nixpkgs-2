From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-smartctl-exporter: unstable-2020-11-14 -> 0.9.0
Date: Sun, 06 Nov 2022 09:59:51 +0000
Message-ID: <199773.c1304762291@nixpkgs.nixlore.dev>
In-Reply-To: <199773@nixpkgs.nixlore.dev>
References: <199773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199773#issuecomment-1304762291
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The experience of submitting a patch to nix is abysmal

No, it isn't, you are just unfamiliar with it and ranting about it by now. It is definitely far from perfect and has lots of pieces that can be improved but compared to other linux distros it is more accessible. 

> I don't know what is a nixos module

taken from https://nixos.wiki/wiki/NixOS_modules which was the first google result:

```
Modules are files combined by NixOS to produce the full system configuration. A module contains a Nix expression. It declares options for other modules to define (give a value). It processes them and defines options declared in other modules.[[1]](https://nixos.wiki/wiki/NixOS_modules#cite_note-1)

For example, /etc/nixos/configuration.nix is a module. Most other modules are in Nixpkgs-link.png﻿[nixos/modules](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules).
```

This means the change in ``nixos/modules/services/monitoring/prometheus/exporters/smartctl.nix`` is the module change and the commit message should be something like
```
nixos/prometheus-smartctl: supply options via cli instead of file

config file support was removed in 0.8.0
```
