From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Sun, 02 Jun 2024 08:08:01 +0000
Message-ID: <225743.c2143743181@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2143743181
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, here i a screenshot of `qcam` with no camera listed:

![image](https://github.com/NixOS/nixpkgs/assets/9705357/7c927bdb-167f-4ba1-96f7-c16cc8887e53)


And here is the debug output:

```
$ LIBCAMERA_LOG_LEVELS=*:DEBUG qcam
[9:40:42.025491367] [125264]  INFO IPAManager ipa_manager.cpp:143 libcamera is not installed. Adding '/nix/store/src/ipa' to the IPA search path
[9:40:42.025572011] [125264] DEBUG IPAModule ipa_module.cpp:334 ipa_ipu3.so: IPA module /nix/store/x062jabqpl2g7fbyp1z8gnmnizr90y1l-libcamera-0.2.0/lib/libcamera/ipa_ipu3.so is signed
[9:40:42.025586641] [125264] DEBUG IPAManager ipa_manager.cpp:245 Loaded IPA module '/nix/store/x062jabqpl2g7fbyp1z8gnmnizr90y1l-libcamera-0.2.0/lib/libcamera/ipa_ipu3.so'
[9:40:42.025605804] [125264]  INFO Camera camera_manager.cpp:284 libcamera v0.2.0
[9:40:42.025814602] [125269] DEBUG Camera camera_manager.cpp:69 Starting camera manager
[9:40:42.033581371] [125269] DEBUG DeviceEnumerator device_enumerator.cpp:230 New media device "intel-ipu6-isys" created from /dev/media0
[9:40:42.033592688] [125269] DEBUG DeviceEnumerator device_enumerator_udev.cpp:96 Defer media device /dev/media0 due to 24 missing dependencies
[9:40:42.035072256] [125269] DEBUG DeviceEnumerator device_enumerator_udev.cpp:322 All dependencies for media device /dev/media0 found
[9:40:42.035078066] [125269] DEBUG DeviceEnumerator device_enumerator.cpp:258 Added device /dev/media0: intel-ipu6-isys
[9:40:42.035225423] [125269] DEBUG Camera camera_manager.cpp:113 Found registered pipeline handler 'PipelineHandlerIPU3'
[9:40:42.035237116] [125269] DEBUG Camera camera_manager.cpp:113 Found registered pipeline handler 'PipelineHandlerUVC'
```
