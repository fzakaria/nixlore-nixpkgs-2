From: "GrabbenD" <GrabbenD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sway does not start with Vulkan renderer on AMD GPU
Date: Sun, 30 Apr 2023 12:18:04 +0000
Message-ID: <229108.c1529012831@nixpkgs.nixlore.dev>
In-Reply-To: <229108@nixpkgs.nixlore.dev>
References: <229108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229108#issuecomment-1529012831
X-GitHub-Login: GrabbenD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if related but I've also discovered that starting Sway with default renderer (`gles2`) triggers this warning:
```console
$ sway
amdgpu: amdgpu_cs_ctx_create2 failed. (-13)
00:00:00.030 [wlr] [types/wlr_drm_lease_v1.c:715] No DRM backend supplied, failed to create wlr_drm_lease_v1_manager
```
I can run Steam, games and my Brave browser without issues even though the warning is present.
