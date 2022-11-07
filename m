From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xorg: improve splicing situtation
Date: Mon, 07 Nov 2022 05:45:35 +0000
Message-ID: <199912.c1305114468@nixpkgs.nixlore.dev>
In-Reply-To: <199912@nixpkgs.nixlore.dev>
References: <199912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199912#issuecomment-1305114468
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the remaining cross-failures (libFS,libWindowsWM,xf86videoxgi,xf86videotdfx,xf86videor128) are errors like

```
checking whether malloc(0) returns NULL... configure: error: in `/build/libFS-1.0.8':
configure: error: cannot run test program while cross compiling
See `config.log' for more details
```

and

```
xf86-video-xgi-aarch64-unknown-linux-gnu> checking for /nix/store/5bwvj6sr1ckzkjz38inq2s4bvj6fpgic-xorg-server-aarch64-unknown-linux-gnu-1.20.14-dev/include/xorg/dri.h... configure: error: cannot check for file existence when cross compiling
```
