From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.nvidia_x11_production: 525.89.02 -> 525.105.17
Date: Sat, 01 Apr 2023 18:11:10 +0000
Message-ID: <223939.c1493064611@nixpkgs.nixlore.dev>
In-Reply-To: <223939@nixpkgs.nixlore.dev>
References: <223939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223939#issuecomment-1493064611
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having issues building:

```
error: undefined variable 'nvidia'

       at /home/fabian/Development/Open/nixpkgs/main/nixos/modules/hardware/video/nvidia.nix:30:29:

           29|
           30|   ibtSupport = cfg.open || (nvidia.ibtSupport or false);
             |                             ^
           31| in
(use '--show-trace' to show detailed location information)
```

Changing `nvidia` to `cfg` builds.
