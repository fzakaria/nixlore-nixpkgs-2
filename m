From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE "Switch User" menu item and lock screen button no longer present after systemd 246 update
Date: Thu, 17 Sep 2020 01:30:11 +0000
Message-ID: <98141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98141
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
In the "Leave" section of the KDE Application Launcher, the "Switch User" item is no longer present after the update to systemd 246.  It is also missing from the lock screen.  I bisected this down to the 40d2968ebf3 merge commit from #94354.  (Which surprised me -- I was sure it was going to be the very next merge, 7cf3cd3 from #95893.)

**Additional context**
There are discussions of this at KDE, but nothing truly concrete as far as I can tell.  The closest bug seems to be https://bugs.kde.org/show_bug.cgi?id=423526, but it seems to predate this.  Other links I've found while trying to track this down:
https://bugs.kde.org/show_bug.cgi?id=423477
https://phabricator.kde.org/D20237
https://invent.kde.org/plasma/plasma-workspace/-/merge_requests/137
https://bugs.kde.org/show_bug.cgi?id=425792
https://bugs.archlinux.org/task/67623
https://github.com/sddm/sddm/issues/1293

**Notify maintainers**
@ttuegel @andir @edolstra @flokli

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.59, NixOS, 20.09.git.77a22713e5 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98141
