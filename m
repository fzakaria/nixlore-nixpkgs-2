From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcachefs: 2022-05 -> 2022-09
Date: Wed, 27 Jul 2022 14:30:52 +0000
Message-ID: <179396.c1196838151@nixpkgs.nixlore.dev>
In-Reply-To: <179396@nixpkgs.nixlore.dev>
References: <179396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179396#issuecomment-1196838151
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
error: builder for '/nix/store/6qkiyxdrj4p2p76qsxlmrcx3v9qg8n6k-linux-5.18.13-bcachefs-unstable-2022-07-25.drv' failed with exit code 2;
       last 10 log lines:
       >   CC [M]  drivers/gpu/drm/nouveau/nouveau_led.o
       >   CC [M]  drivers/gpu/drm/nouveau/nvc0_fence.o
       >   CC [M]  drivers/gpu/drm/nouveau/nv84_fence.o
       >   CC [M]  drivers/gpu/drm/nouveau/nv50_fence.o
       >   CC [M]  drivers/gpu/drm/nouveau/nv17_fence.o
       >   CC [M]  drivers/gpu/drm/nouveau/nv10_fence.o
       >   LD [M]  drivers/gpu/drm/amd/amdgpu/amdgpu.o
       >   LD [M]  drivers/gpu/drm/nouveau/nouveau.o
       >   AR      drivers/gpu/built-in.a
       >   AR      drivers/built-in.a
       For full logs, run 'nix log /nix/store/6qkiyxdrj4p2p76qsxlmrcx3v9qg8n6k-linux-5.18.13-bcachefs-unstable-2022-07-25.drv'.
```

Last time this was a problem, it was solved by a kernel update. Not sure what to do in the meantime.
