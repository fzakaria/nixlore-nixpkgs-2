From: "p-alik" <p-alik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Sat, 20 Dec 2025 17:38:41 +0000
Message-ID: <225743.c3677984427@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-3677984427
X-GitHub-Login: p-alik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally I was able to build patched kernel with libcamer. Still no sign of life from the camer. 
``` 
$ sudo dmesg --level err 
[   13.706927] int3472-discrete INT3472:01: INT3472 seems to have no dependents.
[   31.348676] ivsc_ace intel_vsc-5db76cf6-0a68-4ed6-9b78-0361635e2447: switch camera to host failed: -110
$ cam -l
[0:01:45.875895006] [4139]  INFO IPAManager ipa_manager.cpp:147 libcamera is not installed. Adding '/nix/store/src/ipa' to the IPA search path
[0:01:45.876022517] [4139]  INFO Camera camera_manager.cpp:340 libcamera v0.6.0
[0:01:45.884152827] [4143]  INFO SimplePipeline simple.cpp:1779 No sensor found for /dev/media0
Available cameras:
$ 
```
