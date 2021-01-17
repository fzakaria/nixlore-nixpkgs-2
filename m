From: "chuahou" <chuahou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Request for help packaging Brother MFC-J625DW printer drivers
Date: Sun, 17 Jan 2021 17:44:42 +0000
Message-ID: <109657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109657
X-GitHub-Login: chuahou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
These are the lpr and cupswrapper drivers for the Brother MFC-J625DW. Debian/RPM packages are available for both, and additionally the source is available for the cupswrapper drivers.

**Metadata**

* homepage URL: https://global.brother
* source URL: [cupswrapper source](https://support.brother.com/g/b/downloadlist.aspx?c=sg&lang=en&prod=mfcj625dw_all&os=128) | [lpr i386 deb](https://support.brother.com/g/b/downloadlist.aspx?c=sg&lang=en&prod=mfcj625dw_all&os=128)
* license: gpl2 (cupswrapper), unfree (lpr)
* platforms: linux

---

I've noticed many parallels with the drivers for the MFC-J6510DW, and so I've used [those](https://github.com/NixOS/nixpkgs/tree/master/pkgs/misc/cups/drivers/mfcj6510dwcupswrapper) [drivers](https://github.com/NixOS/nixpkgs/tree/master/pkgs/misc/cups/drivers/mfcj6510dwlpr) already in nixpkgs as reference to attempt to package the MFC-J625DW's myself.

[This branch](https://github.com/chuahou/nixpkgs/tree/add-mfcj625dw) contains my attempts so far. I've managed to get the packages built and accepted by CUPS, managing to add the printer via the CUPS web interface, but when I try to print anything/print a test page, it says the jobs are "completed at [time]", but the printer doesn't produce any output.

Does anyone have any ideas how I might go about debugging this? I'm not familiar with CUPS or printer drivers at all so I've only managed to try and replicate what existing packages have done so far.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109657
