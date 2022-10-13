From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia-x11: 495.46 -> 520.56.06
Date: Thu, 13 Oct 2022 13:41:28 +0000
Message-ID: <195778.c1277635477@nixpkgs.nixlore.dev>
In-Reply-To: <195778@nixpkgs.nixlore.dev>
References: <195778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195778#issuecomment-1277635477
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ find /nix/store/yd8s4vjqjgmqf3lxfxh10ffl5x2f9kwk-nvidia-x11-520.56.06-6.0 -name 'libcuda*.so*'
/nix/store/yd8s4vjqjgmqf3lxfxh10ffl5x2f9kwk-nvidia-x11-520.56.06-6.0/lib/libcuda.so.520.56.06
/nix/store/yd8s4vjqjgmqf3lxfxh10ffl5x2f9kwk-nvidia-x11-520.56.06-6.0/lib/libcudadebugger.so.520.56.06
/nix/store/yd8s4vjqjgmqf3lxfxh10ffl5x2f9kwk-nvidia-x11-520.56.06-6.0/lib/libcuda.so
/nix/store/yd8s4vjqjgmqf3lxfxh10ffl5x2f9kwk-nvidia-x11-520.56.06-6.0/lib/libcuda.so.1
/nix/store/yd8s4vjqjgmqf3lxfxh10ffl5x2f9kwk-nvidia-x11-520.56.06-6.0/lib/libcudadebugger.so
/nix/store/yd8s4vjqjgmqf3lxfxh10ffl5x2f9kwk-nvidia-x11-520.56.06-6.0/lib/libcudadebugger.so.1
```
No worry, these links are also handled just fine.
