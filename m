From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Kernels 2021-06-28
Date: Wed, 30 Jun 2021 18:34:27 +0000
Message-ID: <128538.c871636911@nixpkgs.nixlore.dev>
In-Reply-To: <128538@nixpkgs.nixlore.dev>
References: <128538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128538#issuecomment-871636911
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm 5.13 doesn't need the patch:

```
applying patch /nix/store/m382nbxyabd66hmn5av0cfc94p9yfss4-revert_enlarge_CP_MEC_DOORBELL_RANGE_UPPER_drm_amdgpu_gfx10.patch
patching file drivers/gpu/drm/amd/amdgpu/gfx_v10_0.c
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file drivers/gpu/drm/amd/amdgpu/gfx_v10_0.c.rej
```
