From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Problem with Qt5 applications in 20.09
Date: Sat, 26 Sep 2020 08:11:32 +0000
Message-ID: <98834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98834
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

A lot of Qt5 apps seems broken in hydra on 20.09 branch.
But they usually work on master, it looks like it is due to a version pinning to Qt5.12 (I think for plasma5), but apps usually want 5.14 or 5.15.

I am not sure of the clean way to fix it:
 * plasma 5.20 is in beta and should be released in october
 * default Qt should be for apps or plasma ?
 * there must be some valid patch in master that we could cherrypick... but no idea to find it

**Notify maintainers**

@ttuegel as the main kde maintainer
@jonringer @worldofpeace as release managers

Any idea ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98834
