From: "jparris" <jparris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaging request ptouch
Date: Sun, 25 Oct 2020 23:58:48 +0000
Message-ID: <101712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101712
X-GitHub-Login: jparris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
 ptouch is a command line tool to print labels on Brother P-Touch printers on Linux.

The printer is accessed directly using libusb, so there is no need to install the printer in CUPS.

Currently supported Brother label printers
- PT-2420PC
- PT-1230PC
- PT-2430PC
- PT-2730 (was reported to need 48 blank lines before actual content)
- PT-E500 (was reported to need some padding white pixels)
- PT-D450

**Metadata**

* homepage URL: https://mockmoon-cybernetics.ch/computer/p-touch2430pc/
* source URL: https://mockmoon-cybernetics.ch/cgi/cgit/linux/ptouch-print.git
* license: gpl3 https://mockmoon-cybernetics.ch/cgi/cgit/linux/ptouch-print.git/tree/COPYING
* platforms:  linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101712
