From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia prime offload does not seem to work with wayland
Date: Sun, 03 Jan 2021 02:40:40 +0000
Message-ID: <90152.c753559148@nixpkgs.nixlore.dev>
In-Reply-To: <90152@nixpkgs.nixlore.dev>
References: <90152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90152#issuecomment-753559148
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For me it's broken on both, lightdm and gdm

Running fine here, fresh install in a new SSD, also lightdm and in unstable channel.

```bash

Sat Jan  2 23:39:35 2021       
+-----------------------------------------------------------------------------+
| NVIDIA-SMI 455.45.01    Driver Version: 455.45.01    CUDA Version: 11.1     |
|-------------------------------+----------------------+----------------------+
| GPU  Name        Persistence-M| Bus-Id        Disp.A | Volatile Uncorr. ECC |
| Fan  Temp  Perf  Pwr:Usage/Cap|         Memory-Usage | GPU-Util  Compute M. |
|                               |                      |               MIG M. |
|===============================+======================+======================|
|   0  GeForce MX130       Off  | 00000000:01:00.0 Off |                  N/A |
| N/A   90C    P0    N/A /  N/A |   1622MiB /  2004MiB |    100%      Default |
|                               |                      |                  N/A |
+-------------------------------+----------------------+----------------------+
                                                                               
+-----------------------------------------------------------------------------+
| Processes:                                                                  |
|  GPU   GI   CI        PID   Type   Process name                  GPU Memory |
|        ID   ID                                                   Usage      |
|=============================================================================|
|    0   N/A  N/A      2663      G   ...xorg-server-1.20.10/bin/X       28MiB |
|    0   N/A  N/A     30260      G   ...e/Steam/ubuntu12_32/steam       15MiB |
|    0   N/A  N/A     30309      G   ./steamwebhelper                    1MiB |
|    0   N/A  N/A     31027    C+G   ...ACE COMBAT 7\Ace7Game.exe     1563MiB |
+-----------------------------------------------------------------------------+
```

EDIT: SDDM also working...
