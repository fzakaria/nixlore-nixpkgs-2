From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_flatpak:_1.14.0_=E2=86=92_1.14.1?=
Date: Thu, 15 Dec 2022 15:35:00 +0000
Message-ID: <206248.c1353279164@nixpkgs.nixlore.dev>
In-Reply-To: <206248@nixpkgs.nixlore.dev>
References: <206248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206248#issuecomment-1353279164
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No test difference from xdg-desktop-portal:

```
SUMMARY: total=6; passed=4; skipped=0; failed=2; user=1.5s; system=1.3s; maxrss=26216
FAIL: xdg-desktop-portal/test-document-fuse.sh.test (Child process killed by signal 9)
FAIL: xdg-desktop-portal/test-portals.test (Child process killed by signal 5)
```

No test difference from flatpak:

```
SUMMARY: total=50; passed=38; skipped=0; failed=12; user=1388.7s; system=1053.8s; maxrss=441884
FAIL: flatpak/test-bundle@system-norevokefs.wrap.test (Child process exited with code 1)
FAIL: flatpak/test-bundle@system.wrap.test (Child process exited with code 1)
FAIL: flatpak/test-bundle@user.wrap.test (Child process exited with code 1)
FAIL: flatpak/test-history.sh.test (Child process exited with code 1)
FAIL: flatpak/test-prune.sh.test (Child process exited with code 1)
FAIL: flatpak/test-run@system,deltas.wrap.test (Child process exited with code 1)
FAIL: flatpak/test-run@system,nodeltas.wrap.test (Child process exited with code 1)
FAIL: flatpak/test-run@system-norevokefs,deltas.wrap.test (Child process exited with code 1)
FAIL: flatpak/test-run@system-norevokefs,nodeltas.wrap.test (Child process exited with code 1)
FAIL: flatpak/test-run@user,deltas.wrap.test (Child process exited with code 1)
FAIL: flatpak/test-run@user,nodeltas.wrap.test (Child process exited with code 1)
FAIL: flatpak/test-seccomp.sh.test (Child process exited with code 1)
```
