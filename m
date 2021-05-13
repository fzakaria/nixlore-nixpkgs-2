From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kernel: ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PR00._CPC]
Date: Thu, 13 May 2021 23:40:10 +0000
Message-ID: <122918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122918
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I see this messages at boot since linux 5.12. It seem not cause any issue, but it's annoying.
```
May 13 03:02:04 gaming kernel: Block layer SCSI generic (bsg) driver version 0.4 loaded (major 251)
May 13 03:02:04 gaming kernel: io scheduler mq-deadline registered
May 13 03:02:04 gaming kernel: io scheduler kyber registered
May 13 03:02:04 gaming kernel: ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PR00._CPC], AE_NOT_FOUND (20210105/psargs-330)
May 13 03:02:04 gaming kernel: ACPI Error: Aborting method \_SB.PR01._CPC due to previous error (AE_NOT_FOUND) (20210105/psparse-529)
May 13 03:02:04 gaming kernel: ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PR00._CPC], AE_NOT_FOUND (20210105/psargs-330)
May 13 03:02:04 gaming kernel: ACPI Error: Aborting method \_SB.PR02._CPC due to previous error (AE_NOT_FOUND) (20210105/psparse-529)
May 13 03:02:04 gaming kernel: ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PR00._CPC], AE_NOT_FOUND (20210105/psargs-330)
May 13 03:02:04 gaming kernel: ACPI Error: Aborting method \_SB.PR03._CPC due to previous error (AE_NOT_FOUND) (20210105/psparse-529)
May 13 03:02:04 gaming kernel: ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PR00._CPC], AE_NOT_FOUND (20210105/psargs-330)
May 13 03:02:04 gaming kernel: ACPI Error: Aborting method \_SB.PR04._CPC due to previous error (AE_NOT_FOUND) (20210105/psparse-529)
May 13 03:02:04 gaming kernel: ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PR00._CPC], AE_NOT_FOUND (20210105/psargs-330)
May 13 03:02:04 gaming kernel: ACPI Error: Aborting method \_SB.PR05._CPC due to previous error (AE_NOT_FOUND) (20210105/psparse-529)
May 13 03:02:04 gaming kernel: ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PR00._CPC], AE_NOT_FOUND (20210105/psargs-330)
May 13 03:02:04 gaming kernel: ACPI Error: Aborting method \_SB.PR06._CPC due to previous error (AE_NOT_FOUND) (20210105/psparse-529)
May 13 03:02:04 gaming kernel: ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PR00._CPC], AE_NOT_FOUND (20210105/psargs-330)
May 13 03:02:04 gaming kernel: ACPI Error: Aborting method \_SB.PR07._CPC due to previous error (AE_NOT_FOUND) (20210105/psparse-529)
May 13 03:02:04 gaming kernel: ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PR00._CPC], AE_NOT_FOUND (20210105/psargs-330)
May 13 03:02:04 gaming kernel: ACPI Error: Aborting method \_SB.PR08._CPC due to previous error (AE_NOT_FOUND) (20210105/psparse-529)
May 13 03:02:04 gaming kernel: ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PR00._CPC], AE_NOT_FOUND (20210105/psargs-330)
May 13 03:02:04 gaming kernel: ACPI Error: Aborting method \_SB.PR09._CPC due to previous error (AE_NOT_FOUND) (20210105/psparse-529)
May 13 03:02:04 gaming kernel: ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PR00._CPC], AE_NOT_FOUND (20210105/psargs-330)
May 13 03:02:04 gaming kernel: ACPI Error: Aborting method \_SB.PR10._CPC due to previous error (AE_NOT_FOUND) (20210105/psparse-529)
May 13 03:02:04 gaming kernel: ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PR00._CPC], AE_NOT_FOUND (20210105/psargs-330)
May 13 03:02:04 gaming kernel: ACPI Error: Aborting method \_SB.PR11._CPC due to previous error (AE_NOT_FOUND) (20210105/psparse-529)
May 13 03:02:04 gaming kernel: ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PR00._CPC], AE_NOT_FOUND (20210105/psargs-330)
May 13 03:02:04 gaming kernel: ACPI Error: Aborting method \_SB.PR12._CPC due to previous error (AE_NOT_FOUND) (20210105/psparse-529)
May 13 03:02:04 gaming kernel: ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PR00._CPC], AE_NOT_FOUND (20210105/psargs-330)
May 13 03:02:04 gaming kernel: ACPI Error: Aborting method \_SB.PR13._CPC due to previous error (AE_NOT_FOUND) (20210105/psparse-529)
May 13 03:02:04 gaming kernel: ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PR00._CPC], AE_NOT_FOUND (20210105/psargs-330)
May 13 03:02:04 gaming kernel: ACPI Error: Aborting method \_SB.PR14._CPC due to previous error (AE_NOT_FOUND) (20210105/psparse-529)
May 13 03:02:04 gaming kernel: ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PR00._CPC], AE_NOT_FOUND (20210105/psargs-330)
May 13 03:02:04 gaming kernel: ACPI Error: Aborting method \_SB.PR15._CPC due to previous error (AE_NOT_FOUND) (20210105/psparse-529)
May 13 03:02:04 gaming kernel: Serial: 8250/16550 driver, 4 ports, IRQ sharing enabled
May 13 03:02:04 gaming kernel: 00:01: ttyS0 at I/O 0x3f8 (irq = 4, base_baud = 115200) is a 16550A
May 13 03:02:04 gaming kernel: intel_pstate: Intel P-state driver initializing
May 13 03:02:04 gaming kernel: intel_pstate: Disabling energy efficiency optimization
May 13 03:02:04 gaming kernel: intel_pstate: HWP enabled
May 13 03:02:04 gaming kernel: drop_monitor: Initializing network drop monitor service
May 13 03:02:04 gaming kernel: NET: Registered protocol family 10
```
**To Reproduce**
Steps to reproduce the behavior:
`boot.kernelPackages = pkgs.linuxPackages_5_12;`

**Expected behavior**
no errors in log

**Additional context**
I found this in a quick search: https://bbs.archlinux.org/viewtopic.php?id=266085

**Notify maintainers**

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.12.2, NixOS, 21.05pre288911.65d6153aec8 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"home-manager, nixos-21.05pre288911.65d6153aec8, nixos-hardware, nixos-unstable-21.05pre288911.65d6153aec8"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/122918
