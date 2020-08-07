From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Status of packaging the Deepin Desktop Environment (DDE)
Date: Fri, 07 Aug 2020 14:50:25 +0000
Message-ID: <94870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94870
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some time ago I have started an effort to package the Deepin Desktop Environment for NixOS, with the help of @worldofpeace. It has been a difficult task. In the following I comment some aspects of it.

- Packaging for NixOS is incomplete, missing basically a module service for the deepin desktop and bug fixes.
- It depends on KWin, which still does not work when launched from DDE.
- There are too many things to fix related to upstream assumptions about Filesystem Hierarchy Standard (FHS) compliance when packaging for NixOS.
- Upstream develops for both a proprietary linux distribution ([UOS](https://en.wikipedia.org/wiki/Unity_Operating_System)) and a free one ([Deepin Linux)](https://www.deepin.org/en/), clearly prioritizing the first one.
- Upstream releases are of poor quality in general, many times with serious bugs, and without a distinction between stable and unstable versions.
- There was a hiatus in upstream releases from middle 2019 to about April 2020, as upstream were focusing only in UOS.
- Packages already in nixpkgs are now too old, and many of them are broken.
- Recently upstream released applications (like deepin-terminal, deepin-editor, etc.) do not run well outside of DDE anymore.
- It seems that only Archlinux is currently trying to keep their distribution of DDE up to date.

It has taken too much of my time to try to evolve DDE on NixOS. As I have no expertise on Qt development, the issue of making KWin work for DDE seems too difficult also.

Considering all of this, I am inclined to abandon this project and remove the packages from nixpkgs.

I would like to know what other NixOS developers think about this situation. What directions should we follow?

cc @worldofpeace @jtojnar @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94870
