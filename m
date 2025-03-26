From: "thecas" <thecas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Wed, 26 Mar 2025 11:45:13 +0000
Message-ID: <225743.c2754124648@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2754124648
X-GitHub-Login: thecas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure / Partial success (works in google meet in Chromium, but not in other sites)

ThinkPad X1 Yoga Gen 8

25.05.20250325.698214a (Warbler)

Linux laptop 6.14.0 #1-NixOS SMP PREEMPT_DYNAMIC Mon Mar 24 14:02:41 UTC 2025 x86_64 GNU/Linux

```
intel_ipu6_psys       122880  0
intel_ipu6_isys       143360  6
videobuf2_dma_sg       28672  1 intel_ipu6_isys
videobuf2_v4l2         40960  1 intel_ipu6_isys
videobuf2_common       98304  4 videobuf2_v4l2,intel_ipu6_isys,videobuf2_dma_sg,videobuf2_memops
intel_ipu6             90112  8 intel_ipu6_isys,intel_ipu6_psys
ipu_bridge             28672  2 intel_ipu6,intel_ipu6_isys
intel_skl_int3472_tps68470    24576  0
v4l2_fwnode            36864  7 intel_ipu6_isys,ov2740
intel_skl_int3472_discrete    28672  1
v4l2_async             32768  3 v4l2_fwnode,intel_ipu6_isys,ov2740
intel_skl_int3472_common    16384  2 intel_skl_int3472_tps68470,intel_skl_int3472_discrete
videodev              405504  15 v4l2_async,v4l2_fwnode,videobuf2_v4l2,v4l2loopback,intel_ipu6_isys,ov2740
mc                     90112  8 v4l2_async,videodev,videobuf2_v4l2,intel_ipu6_isys,videobuf2_common,ov2740
led_class              24576  8 snd_hda_codec_generic,videodev,input_leds,wacom,libphy,iwlmvm,thinkpad_acpi,intel_skl_int3472_discrete
```
```
[    0.010549] ACPI: SSDT 0x000000005D0F4000 000150 (v02 LENOVO IpuSsdt  00001000 INTL 20200717)
[   14.208916] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   14.218060] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   14.219172] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   14.234394] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   14.245095] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   14.249157] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   14.264301] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   14.275195] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   14.281461] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   14.284226] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   14.286571] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   14.288103] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   14.289899] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   14.290830] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   14.292610] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   14.293546] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   14.294682] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   14.295649] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   14.296776] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   14.325226] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   14.326159] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   14.327213] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   14.330196] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   14.331333] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   14.332235] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   14.333494] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   14.335867] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   14.336678] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   14.356777] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   14.357547] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   14.364343] intel-ipu6 0000:00:05.0: enabling device (0000 -> 0002)
[   14.369873] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   14.372924] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   14.374257] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   14.390078] intel-ipu6 0000:00:05.0: Found supported sensor INT3474:01
[   14.390234] intel-ipu6 0000:00:05.0: Connected 1 cameras
[   14.391260] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   14.391320] intel-ipu6 0000:00:05.0: Sending BOOT_LOAD to CSE
[   14.392124] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   14.396277] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   14.400563] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   14.404226] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   14.406048] intel-ipu6 0000:00:05.0: Sending AUTHENTICATE_RUN to CSE
[   14.406114] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   14.409539] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   14.411192] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   14.415420] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   14.416694] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   14.417281] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   14.434777] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   14.439994] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   14.452697] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   14.455530] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   14.458565] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   14.467277] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   14.467874] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   14.479465] intel-ipu6 0000:00:05.0: CSE authenticate_run done
[   14.479475] intel-ipu6 0000:00:05.0: IPU6-v3[a75d] hardware version 5
[   14.480939] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   14.484653] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   14.485487] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   14.502810] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   14.503714] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   14.504173] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   14.534206] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   14.547429] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   14.587393] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   14.587956] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   14.623895] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   14.625993] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   14.637729] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   14.650028] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   14.651510] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   14.659628] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   14.669988] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   14.679715] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   14.693111] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   14.703130] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   14.709435] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   14.715456] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   14.721357] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   14.724803] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   14.735378] intel_ipu6_psys.psys intel_ipu6.psys.40: pkg_dir entry count:8
[   14.735420] intel_ipu6_psys.psys intel_ipu6.psys.40: psys probe minor: 0
[   14.736956] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   14.743935] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   15.104799] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   15.109806] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   15.152132] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   15.159701] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   15.160847] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   15.165490] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   15.171305] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   15.178343] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   15.189888] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   15.195255] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   15.215097] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   15.219555] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   15.230697] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   15.235368] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   15.247948] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   15.254642] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   15.261142] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   15.264953] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   15.272707] int3472-discrete INT3472:06: cannot find GPIO chip INTC1096:00, deferring
[   15.276497] int3472-discrete INT3472:05: cannot find GPIO chip INTC1096:00, deferring
[   65.707515] intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-1 error: Multiple packet header errors detected
[   65.707522] intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-1 error: Payload checksum (CRC) error
[   65.707523] intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-1 error: Inter-frame long packet discarded
[   66.159477] intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-1 error: Single packet header error corrected
[   66.159483] intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-1 error: Multiple packet header errors detected
[   66.159484] intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-1 error: Payload checksum (CRC) error
[   66.159485] intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-1 error: Incomplete long packet detected
[   66.159485] intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-1 error: Frame sync error
[   66.159486] intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-1 error: Line sync error
[   66.159487] intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-1 error: Inter-frame short packet discarded
```

```
        Device (CAM0)
        {
            Name (_HID, "INT3471")  // _HID: Hardware ID
            Name (_DDN, "IMX135-CRDG2")  // _DDN: DOS Device Name
            Name (_UID, "0")  // _UID: Unique ID
--
        Device (CAM1)
        {
            Name (_HID, "INT3474")  // _HID: Hardware ID
            Name (_DDN, "OV2740-CRDG2")  // _DDN: DOS Device Name
            Name (_UID, "0")  // _UID: Unique ID
```
