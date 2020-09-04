From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: using mesa iris I get the error "kernel to old"
Date: Fri, 04 Sep 2020 14:35:41 +0000
Message-ID: <97103.c687184721@nixpkgs.nixlore.dev>
In-Reply-To: <97103@nixpkgs.nixlore.dev>
References: <97103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97103#issuecomment-687184721
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am running unstable.
Should I try to retrieve the error message then? 
How do I see if I am using iris?

In lsmod I just see the i915 driver
```
i915                 2494464  24
cec                    49152  1 i915
drm_kms_helper        188416  2 i915,nouveau
drm                   503808  15 drm_kms_helper,i915,ttm,nouveau
intel_gtt              24576  1 i915
i2c_algo_bit           16384  2 i915,nouveau
i2c_core               77824  10 i2c_designware_platform,videodev,i2c_hid,i2c_designware_core,drm_kms_helper,i2c_algo_bit,i2c_i801,i915,nouveau,drm
video                  49152  3 asus_wmi,i915,nouveau
backlight              20480  5 video,asus_wmi,i915,nouveau,drm
```
