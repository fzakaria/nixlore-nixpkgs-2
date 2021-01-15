From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nufraw: segmentation fault
Date: Fri, 15 Jan 2021 13:42:30 +0000
Message-ID: <109444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109444
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`nufraw` runs into an segmentation fault when the raw image needs to be processed. Extracting images with `--embedded-image` does not create a segmentation fault.

This is a follow up to #108993 and #108626

**To Reproduce**
```
./nufraw-batch --out-type=png --noexif --output=/tmp/preview.png ~/Photos/P1250767.RW2
[1]    15111 segmentation fault (core dumped)  ./nufraw-batch --out-type=png --noexif
```
**Expected behavior**
An png image should be created.

**Notify maintainers**

**Metadata**
nixpkgs master 4a45d6a60f7c10e8cf81fa36a0cfacf292693893

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- nufraw
- nufraw-thumbnailer
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109444
