From: "lboklin" <lboklin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: enable nvidiaWayland by default
Date: Tue, 30 Nov 2021 14:36:28 +0000
Message-ID: <147153.c982695772@nixpkgs.nixlore.dev>
In-Reply-To: <147153@nixpkgs.nixlore.dev>
References: <147153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147153#issuecomment-982695772
X-GitHub-Login: lboklin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be set even if `gdm.enabled = false`. I use Plasma but was still hit with this assertion:
```
error:
       Failed assertions:
       - You cannot use wayland with GDM without modesetting enabled for NVIDIA drivers, set `hardware.nvidia.modesetting.enable = true`
```
