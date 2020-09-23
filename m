From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update to ROCm 3.8.0
Date: Wed, 23 Sep 2020 09:30:19 +0000
Message-ID: <98230.c697248438@nixpkgs.nixlore.dev>
In-Reply-To: <98230@nixpkgs.nixlore.dev>
References: <98230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98230#issuecomment-697248438
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, seems to build and work fine. `clinfo` works, other OpenCL samples hang my (unsupported) GPU, so same as 3.7 for me.

```
$ nixpkgs-review pr 98230
9 packages built:
rocclr rocm-cmake rocm-comgr rocm-device-libs rocm-opencl-icd rocm-opencl-runtime rocm-runtime rocm-smi rocm-thunk
```
