From: "terinjokes" <terinjokes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Raspberry Pi 3B+ does not boot with latest kernel from 21.11
Date: Wed, 02 Mar 2022 01:32:06 +0000
Message-ID: <162435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162435
X-GitHub-Login: terinjokes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

This is a 21.11 follow up of #142848. I was running 21.11, and upgraded today (to 5.10.102) and now my boot fails with:

```
Moving image from 0x80000 to 0x200000, end=3140000
ERROR: RD image overlaps OS image (OS=0x200000..0x3140000)
[...]
SCRIPT FAILED: continuing...
libfdt fdt_check_header(): FDT_ERR_BADMAGIC
```

Per `/etc/extlinux/extlinux.conf`, I had upgraded to `2022-03-02 00:25 - 21.11.336182.a25df4c2b79`.

## Expected behavior

Successfully boot from the SD card.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/162435
