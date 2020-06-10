From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sof-firmware: 1.4.2 -> 1.5.1
Date: Wed, 10 Jun 2020 12:22:55 +0000
Message-ID: <89957.c641967716@nixpkgs.nixlore.dev>
In-Reply-To: <89957@nixpkgs.nixlore.dev>
References: <89957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89957#issuecomment-641967716
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just booted my x1 carbon gen 7 with new firmware, it works normally:
```
[    7.345822] sof-audio-pci 0000:00:1f.3: use msi interrupt mode
[    7.371687] sof-audio-pci 0000:00:1f.3: hda codecs found, mask 5
[    7.371689] sof-audio-pci 0000:00:1f.3: using HDA machine driver skl_hda_dsp_generic now
[    7.373705] sof-audio-pci 0000:00:1f.3: unexpected ipc interrupt raised!
[    7.373706] sof-audio-pci 0000:00:1f.3: error: no reply expected, received 0x0
[    7.476532] sof-audio-pci 0000:00:1f.3: Firmware info: version 1:5:0-7e6cd
[    7.476534] sof-audio-pci 0000:00:1f.3: Firmware: ABI 3:16:0 Kernel ABI 3:12:0
[    7.476534] sof-audio-pci 0000:00:1f.3: warn: FW ABI is more recent than kernel
[    7.476866] sof-audio-pci 0000:00:1f.3: warning: unknown ext header type 3 size 0x1c
[    7.476883] sof-audio-pci 0000:00:1f.3: warning: unknown ext header type 4 size 0x10
[    7.476902] sof-audio-pci 0000:00:1f.3: firmware boot complete
```
With same errors like before ( error: no reply expected, received 0x0 ), dmic works normally (like before).

I'm happy with the patch, hope they will add `go.sh` next time we will do update.

Thanks!
