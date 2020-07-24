From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_flatpak:_1.6.3_=E2=86=92_1.8.1?=
Date: Fri, 24 Jul 2020 16:04:35 +0000
Message-ID: <93771.c663611972@nixpkgs.nixlore.dev>
In-Reply-To: <93771@nixpkgs.nixlore.dev>
References: <93771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93771#issuecomment-663611972
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After 62 minutes, just the two new tests are failing so quite nice:

```
vm-test-run-flatpak> SUMMARY: total=32; passed=30; skipped=0; failed=2; user=820.8s; system=589.3s; maxrss=445132
vm-test-run-flatpak> FAIL: flatpak/test-oci-registry@user.wrap.test (Child process exited with code 1)
vm-test-run-flatpak> FAIL: flatpak/test-oci-registry@system.wrap.test (Child process exited with code 1)
```
