From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] linux_6_5: init, stable/LTS kernels upgrade
Date: Wed, 30 Aug 2023 20:47:20 +0000
Message-ID: <251929.c1699817670@nixpkgs.nixlore.dev>
In-Reply-To: <251929@nixpkgs.nixlore.dev>
References: <251929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251929#issuecomment-1699817670
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke 5.10 with
```
../sound/soc/intel/boards/sof_sdw.c:208:41: error: 'RT711_JD2_100K' undeclared here (not in a function)
  208 |                 .driver_data = (void *)(RT711_JD2_100K),
      |                                         ^~~~~~~~~~~~~~
```
Hydra e.g. https://hydra.nixos.org/build/233264524
