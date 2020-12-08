From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorg.xorgserver: strange crash on Intel GPU
Date: Tue, 08 Dec 2020 16:58:21 +0000
Message-ID: <102942.c740761747@nixpkgs.nixlore.dev>
In-Reply-To: <102942@nixpkgs.nixlore.dev>
References: <102942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102942#issuecomment-740761747
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get:

```
[    35.641] (II) Module cirrus: vendor="X.Org Foundation"
[    35.641] 	compiled for 1.20.10, module version = 1.5.3
[    35.641] 	Module class: X.Org Video Driver
[    35.641] 	ABI class: X.Org Video Driver, version 24.1
[    35.641] (II) LoadModule: "vesa"
[    35.641] (II) Loading /nix/store/8qsj0lqbifxqgd9yhkc38dydn6w81l8v-xf86-video-vesa-2.4.0/lib/xorg/modules/drivers/vesa_drv.so
[    35.641] (II) Module vesa: vendor="X.Org Foundation"
[    35.641] 	compiled for 1.20.10, module version = 2.4.0
[    35.641] 	Module class: X.Org Video Driver
[    35.641] 	ABI class: X.Org Video Driver, version 24.1
[    35.642] (II) LoadModule: "modesetting"
[    35.642] (II) Loading /nix/store/yb49jd4r8qnv552gcxfzf09g4pb9yvzq-xorg-server-1.20.10/lib/xorg/modules/drivers/modesetting_drv.so
[    35.642] (II) Module modesetting: vendor="X.Org Foundation"
[    35.642] 	compiled for 1.20.10, module version = 1.20.10
[    35.642] 	Module class: X.Org Video Driver
[    35.642] 	ABI class: X.Org Video Driver, version 24.1
[    35.642] (II) CIRRUS: driver for Cirrus chipsets: CLGD5430, CLGD5434-4, CLGD5434-8,
	CLGD5436, CLGD5446, CLGD5480, CL-GD5462, CL-GD5464, CL-GD5464BD,
	CL-GD5465, CL-GD7548, CL-GD7555, CL-GD7556
[    35.642] (II) VESA: driver for VESA chipsets: vesa
[    35.642] (II) modesetting: Driver for Modesetting Kernel Drivers: kms
[    35.642] (WW) Falling back to old probe method for cirrus
[    35.642] vesa: Ignoring device with a bound kernel driver
[    35.642] (EE) open /dev/dri/card0: No such file or directory
[    35.642] (WW) Falling back to old probe method for modesetting
[    35.642] (EE) open /dev/dri/card0: No such file or directory
[    35.642] (EE) Screen 0 deleted because of no matching config section.
[    35.642] (II) UnloadModule: "vesa"
[    35.642] (EE) Screen 0 deleted because of no matching config section.
[    35.642] (II) UnloadModule: "modesetting"
[    35.642] (EE) Device(s) detected, but none match those in the config file.
[    35.642] (EE) 
Fatal server error:
[    35.642] (EE) no screens found(EE) 
[    35.642] (EE) 
Please consult the The X.Org Foundation support 
	 at http://wiki.x.org
 for help. 
[    35.642] (EE) Please also check the log file at "/var/log/X.0.log" for additional information.
[    35.642] (EE) 
[    35.642] (EE) Server terminated with error (1). Closing log file.
```
