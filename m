From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vaapi failure for amdgpu
Date: Fri, 17 Mar 2023 11:31:10 +0000
Message-ID: <221535.c1473695809@nixpkgs.nixlore.dev>
In-Reply-To: <221535@nixpkgs.nixlore.dev>
References: <221535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221535#issuecomment-1473695809
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I do get something from that `nm` call:

```
❯ nm -D /run/opengl-driver/lib/dri/radeonsi_drv_video.so | grep __vaDriver
000000000006b850 T __vaDriverInit_1_17
```
