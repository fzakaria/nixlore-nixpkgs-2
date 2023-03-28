From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plasma5: default phononBackend should be vlc
Date: Tue, 28 Mar 2023 17:48:42 +0000
Message-ID: <223599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223599
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

services.xserver.desktopManager.plasma5.phononBackend defaults to gstreamer. We should swap this to VLC.

From [KDE's packaging recommendations](https://community.kde.org/Distributions/Packaging_Recommendations):

> phonon-vlc (this is the only maintained and supported Phonon backend for KDE apps that use Phonon for their multimedia needs; the alternative phonon-gstreamer has been unmaintained since 2013 and should not be shipped by default, or at all, ideally)

We could also consider removing the gstreamer backend entirely or deprecating the option.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/223599
