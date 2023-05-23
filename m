From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa: fix cross compilation to x86_64
Date: Tue, 23 May 2023 18:47:24 +0000
Message-ID: <233628.c1559964326@nixpkgs.nixlore.dev>
In-Reply-To: <233628@nixpkgs.nixlore.dev>
References: <233628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233628#issuecomment-1559964326
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 233628` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build:

- mesa
- mesa.debug (mesa.debug.debug ,mesa.debug.dev ,mesa.debug.drivers ,mesa.debug.driversdev ,mesa.debug.opencl ,mesa.debug.osmesa ,mesa.debug.spirv2dxil)
- mesa.dev (mesa.dev.debug ,mesa.dev.dev ,mesa.dev.drivers ,mesa.dev.driversdev ,mesa.dev.opencl ,mesa.dev.osmesa ,mesa.dev.spirv2dxil)
- mesa.drivers (mesa.drivers.debug ,mesa.drivers.dev ,mesa.drivers.drivers ,mesa.drivers.driversdev ,mesa.drivers.opencl ,mesa.drivers.osmesa ,mesa.drivers.spirv2dxil)
- mesa.driversdev (mesa.driversdev.debug ,mesa.driversdev.dev ,mesa.driversdev.drivers ,mesa.driversdev.driversdev ,mesa.driversdev.opencl ,mesa.driversdev.osmesa ,mesa.driversdev.spirv2dxil)
- mesa.opencl (mesa.opencl.debug ,mesa.opencl.dev ,mesa.opencl.drivers ,mesa.opencl.driversdev ,mesa.opencl.opencl ,mesa.opencl.osmesa ,mesa.opencl.spirv2dxil)
- mesa.osmesa (mesa.osmesa.debug ,mesa.osmesa.dev ,mesa.osmesa.drivers ,mesa.osmesa.driversdev ,mesa.osmesa.opencl ,mesa.osmesa.osmesa ,mesa.osmesa.spirv2dxil)
- mesa.spirv2dxil (mesa.spirv2dxil.debug ,mesa.spirv2dxil.dev ,mesa.spirv2dxil.drivers ,mesa.spirv2dxil.driversdev ,mesa.spirv2dxil.opencl ,mesa.spirv2dxil.osmesa ,mesa.spirv2dxil.spirv2dxil)
