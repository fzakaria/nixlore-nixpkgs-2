From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: iscan-gt-s600-100 (epkowa Perfect V100 Photo)
Date: Thu, 25 May 2023 19:07:59 +0000
Message-ID: <234044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234044
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

ok, currently it is a bit weird, as http://sane-project.org/lists/sane-backends-external.html lists Perfection V100 Photo as requiring iscan-gt-s600, but the -s600 currently present in nixpkgs provides support for V600 instead, which appears to be a naming mix-up (non-symmetric to the firmware url name). if necessary, I am probably able to provide at least some USB ID found in the wild on such scanner...

**Metadata**

* homepage URL: https://support.epson.net/linux/en/iscan.php?model=gt-s600&version=2.30.4
* firmware URL: https://download2.ebz.epson.net/iscan/plugin/gt-s600/rpm/x64/iscan-gt-s600-bundle-2.30.4.x64.rpm.tar.gz
* license: non-free Epson whatever
* platforms: unix?

This got fixed by 82aeb7fba13e2591d2338b9988c8ccf150201df4

---
GitHub: https://github.com/NixOS/nixpkgs/issues/234044
