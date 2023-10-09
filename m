From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libcue CVE "1-Click RCE on GNOME (CVE-2023-43641)"
Date: Mon, 09 Oct 2023 21:03:55 +0000
Message-ID: <260074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260074
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.blog/2023-10-09-coordinated-disclosure-1-click-rce-on-gnome-cve-2023-43641/

~~libcue hasn't published a fix yet.~~ arch uses this patch: https://gitlab.archlinux.org/archlinux/packaging/packages/libcue/-/commit/035bddf10ab0936e41daf829dac0ef3bd56bd2ce  
upstream patch: https://github.com/lipnitsk/libcue/commit/fdf72c8bded8d24cfa0608b8e97f2eed210a920e

@astsmtl 

#260052 - sandbox fix in gnome tracker-miners that should mitigate this

---
GitHub: https://github.com/NixOS/nixpkgs/issues/260074
