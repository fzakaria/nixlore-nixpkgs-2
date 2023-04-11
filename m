From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/7]_[release-22.11]_xdg-desktop-portal:_1.15.0_?= =?utf-8?q?=E2=86=92_1.16.0,_flatpak:_1.14.0_=E2=86=92_1.14.1,_flatpak:_1.?= =?utf-8?q?14.1_=E2=86=92_1.14.2,_flatpak:_1.14.2_->_1.14.4?=
Date: Tue, 11 Apr 2023 00:37:07 +0000
Message-ID: <225643.c1502520027@nixpkgs.nixlore.dev>
In-Reply-To: <225643@nixpkgs.nixlore.dev>
References: <225643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225643#issuecomment-1502520027
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no [test difference](https://github.com/NixOS/nixpkgs/pull/225487#issuecomment-1501215552) for flatpak

```
SUMMARY: total=50; passed=38; skipped=0; failed=12; user=1145.7s; system=772.3s; maxrss=441560
FAIL: flatpak/test-run@user,deltas.wrap.test (Child process exited with code 1)
FAIL: flatpak/test-bundle@system.wrap.test (Child process exited with code 1)
FAIL: flatpak/test-history.sh.test (Child process exited with code 1)
FAIL: flatpak/test-seccomp.sh.test (Child process exited with code 1)
FAIL: flatpak/test-run@system,deltas.wrap.test (Child process exited with code 1)
FAIL: flatpak/test-prune.sh.test (Child process exited with code 1)
FAIL: flatpak/test-run@system-norevokefs,deltas.wrap.test (Child process exited with code 1)
FAIL: flatpak/test-run@system-norevokefs,nodeltas.wrap.test (Child process exited with code 1)
FAIL: flatpak/test-bundle@user.wrap.test (Child process exited with code 1)
FAIL: flatpak/test-bundle@system-norevokefs.wrap.test (Child process exited with code 1)
FAIL: flatpak/test-run@system,nodeltas.wrap.test (Child process exited with code 1)
FAIL: flatpak/test-run@user,nodeltas.wrap.test (Child process exited with code 1)
```
