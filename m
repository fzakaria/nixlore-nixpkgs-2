From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/pipewire: add transparent ALSA/PulseAudio/JACK support
Date: Thu, 10 Sep 2020 21:13:19 +0000
Message-ID: <93725.c690734748@nixpkgs.nixlore.dev>
In-Reply-To: <93725@nixpkgs.nixlore.dev>
References: <93725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93725#issuecomment-690734748
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think they do exist but I get:

```
error: attribute 'jack' missing, at /nix/store/fg8rw7f66mjylv2r1ynkhgcj54zlbbkb-source/nixos/modules/services/desktops/pipewire.nix:14:14
```

or:

```
error: attribute 'pulse' missing, at /nix/store/fg8rw7f66mjylv2r1ynkhgcj54zlbbkb-source/nixos/modules/services/desktops/pipewire.nix:18:14
(use '--show-trace' to show detailed location information)
```

when I try to use them. `alsa` is fine.
