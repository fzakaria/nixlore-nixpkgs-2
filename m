From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencl-headers: use cmake build
Date: Wed, 13 Sep 2023 03:18:26 +0000
Message-ID: <254870.c1716880215@nixpkgs.nixlore.dev>
In-Reply-To: <254870@nixpkgs.nixlore.dev>
References: <254870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254870#issuecomment-1716880215
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ tree result-old/
result
└── include
   └── CL
      ├── cl.h
      ├── cl_d3d10.h
      ├── cl_d3d11.h
      ├── cl_dx9_media_sharing.h
      ├── cl_dx9_media_sharing_intel.h
      ├── cl_egl.h
      ├── cl_ext.h
      ├── cl_ext_intel.h
      ├── cl_gl.h
      ├── cl_gl_ext.h
      ├── cl_half.h
      ├── cl_icd.h
      ├── cl_layer.h
      ├── cl_platform.h
      ├── cl_va_api_media_sharing_intel.h
      ├── cl_version.h
      └── opencl.h

$ tree result-new/
result
├── include
│  └── CL
│     ├── cl.h
│     ├── cl_d3d10.h
│     ├── cl_d3d11.h
│     ├── cl_dx9_media_sharing.h
│     ├── cl_dx9_media_sharing_intel.h
│     ├── cl_egl.h
│     ├── cl_ext.h
│     ├── cl_ext_intel.h
│     ├── cl_gl.h
│     ├── cl_gl_ext.h
│     ├── cl_half.h
│     ├── cl_icd.h
│     ├── cl_layer.h
│     ├── cl_platform.h
│     ├── cl_va_api_media_sharing_intel.h
│     ├── cl_version.h
│     └── opencl.h
├── lib
│  └── pkgconfig
│     └── OpenCL-Headers.pc
└── share
   └── cmake
      └── OpenCLHeaders
         ├── OpenCLHeadersConfig.cmake
         ├── OpenCLHeadersConfigVersion.cmake
         └── OpenCLHeadersTargets.cmake
```
