From: "Anomalocaridid" <Anomalocaridid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add a way to declaratively install LibreOffice extensions
Date: Thu, 01 Jun 2023 16:19:34 +0000
Message-ID: <235416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235416
X-GitHub-Login: Anomalocaridid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
LibreOffice looks for system-wide installed extensions in /usr/lib/libreoffice/share/extensions. This is where Arch Linux packages such as [libreoffice-extension-texmaths](https://archlinux.org/packages/extra/any/libreoffice-extension-texmaths/) places them.

However, since packages' `$out/lib` directories [are not visible to all packages](https://discourse.nixos.org/t/how-to-package-a-libreoffice-extension/28607), there does not currently appear to be a way to package and install LibreOffice extensions.

### Steps to reproduce
n/a


## Technical details
n/a

---
GitHub: https://github.com/NixOS/nixpkgs/issues/235416
