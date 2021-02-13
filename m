From: "tu-maurice" <tu-maurice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] linux >= 5.4.94: No USB devices after suspend
Date: Sat, 13 Feb 2021 12:13:26 +0000
Message-ID: <112060.c778609854@nixpkgs.nixlore.dev>
In-Reply-To: <112060@nixpkgs.nixlore.dev>
References: <112060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112060#issuecomment-778609854
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still an issue with 5.4.96 

```
Feb 13 12:54:44 Thinkmachine kernel: Enabling non-boot CPUs ...
Feb 13 12:54:44 Thinkmachine kernel: x86: Booting SMP configuration:
Feb 13 12:54:44 Thinkmachine kernel: smpboot: Booting Node 0 Processor 1 APIC 0x2
Feb 13 12:54:44 Thinkmachine kernel: CPU1 is up
Feb 13 12:54:44 Thinkmachine kernel: smpboot: Booting Node 0 Processor 2 APIC 0x1
Feb 13 12:54:44 Thinkmachine kernel: CPU2 is up
Feb 13 12:54:44 Thinkmachine kernel: smpboot: Booting Node 0 Processor 3 APIC 0x3
Feb 13 12:54:44 Thinkmachine kernel: CPU3 is up
Feb 13 12:54:44 Thinkmachine kernel: ACPI: EC: interrupt unblocked
Feb 13 12:54:44 Thinkmachine kernel: iwlwifi 0000:04:00.0: Applying debug destination EXTERNAL_DRAM
Feb 13 12:54:44 Thinkmachine kernel: xhci_hcd 0000:00:14.0: Port resume timed out, port 1-7: 0x400603
Feb 13 12:54:44 Thinkmachine kernel: iwlwifi 0000:04:00.0: Applying debug destination EXTERNAL_DRAM
Feb 13 12:54:44 Thinkmachine kernel: nvme nvme0: Shutdown timeout set to 8 seconds
Feb 13 12:54:44 Thinkmachine kernel: nvme nvme0: 4/0/0 default/read/poll queues
Feb 13 12:54:44 Thinkmachine kernel: iwlwifi 0000:04:00.0: FW already configured (0) - re-configuring
Feb 13 12:54:44 Thinkmachine kernel: xhci_hcd 0000:00:14.0: xHCI host not responding to stop endpoint command.
Feb 13 12:54:44 Thinkmachine kernel: xhci_hcd 0000:00:14.0: xHCI host controller not responding, assume dead
Feb 13 12:54:44 Thinkmachine kernel: xhci_hcd 0000:00:14.0: HC died; cleaning up
Feb 13 12:54:44 Thinkmachine kernel: PM: dpm_run_callback(): usb_dev_thaw+0x0/0x10 [usbcore] returns -22
Feb 13 12:54:44 Thinkmachine kernel: PM: Device 2-3 failed to thaw async: error -22
Feb 13 12:54:44 Thinkmachine kernel: mei_hdcp 0000:00:16.0-b638ab7e-94e2-4ea2-a552-d1c54b627f04: bound 0000:00:02.0 (ops i915_globals_exit [i915])
Feb 13 12:54:44 Thinkmachine kernel: PM: Using 3 thread(s) for compression
```
