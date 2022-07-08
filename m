From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can we package opencl-amdgpu-pro-icd?
Date: Fri, 08 Jul 2022 07:56:57 +0000
Message-ID: <168019.c1178676708@nixpkgs.nixlore.dev>
In-Reply-To: <168019@nixpkgs.nixlore.dev>
References: <168019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168019#issuecomment-1178676708
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you specifically looking at pre-vega support from the amdgpu-pro package?
Vega and later is supported by ROCm (actually gfx8+, Polaris and later), so it can be installed with
```
hardware.opengl.extraPackages = [
  rocm-opencl-icd
];
```
and the amdgpu-pro package does exactly that.

Also, that is all open-source :)
