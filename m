From: "NomisIV" <NomisIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ThinLinc
Date: Sun, 29 Nov 2020 21:09:59 +0000
Message-ID: <105399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105399
X-GitHub-Login: NomisIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
ThinLinc is a remote desktop application, like TeamViewer but for Linux. My college uses it to give students remote access to their school linux machines.

There is a generic Linux tarball and a MacOS image downloadable from their website (I have provided links below). The Linux tarball looks like something that would be moved to the filesystem root in a regular distro, and there is a global configuration file (./etc/tlclient.conf) which could be used for configuration options. I would personally find options for "FULL_SCREEN_MODE" and "OPTIONS_POPUP_KEY" particulary useful.

If someone knows how this could be done but doesn't have the time to do it themselves, please leave an explanation or a link to a relevant webpage. I would be happy to become a maintainer of this package, if I just knew the how-tos.

Here is the link to the AUR PKGBUILD for reference: https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=tlclient

If there are any questions, I'll be happy to provide more information

**Metadata**

* homepage URL: https://www.cendio.com/
* source URL: https://www.cendio.com/downloads/clients/tl-4.12.0-6517-client-linux-dynamic-x86_64.tar.gz (Linux) / https://www.cendio.com/downloads/clients/tl-4.12.0_6517-client-macos.iso (MacOS)
* license: nonfree (I think)
* platforms: unix, linux, darwin, (armv7?)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105399
