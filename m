From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: krita 5.0.2: fails to build
Date: Sun, 24 Apr 2022 12:58:55 +0000
Message-ID: <170091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170091
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Krita fails to build with the following error

```
/build/krita-5.0.2/plugins/impex/raw/3rdparty/libkdcraw/src/kdcraw.cpp: In member function 'bool KDcrawIface::KDcraw::extractRAWData(const QString&, QByteArray&, KDcrawIface::DcrawInfoContainer&, unsigned int)'
:
/build/krita-5.0.2/plugins/impex/raw/3rdparty/libkdcraw/src/kdcraw.cpp:386:24: error: 'struct libraw_output_params_t' has no member named 'shot_select'
  386 |     raw.imgdata.params.shot_select = shotSelect;
      |                        ^~~~~~~~~~~
```

### Steps To Reproduce
Steps to reproduce the behavior:

Build `/nix/store/phqfm6gn6k7ql57i27ypmnvdxmz21q03-krita-5.0.2.drv`

### Expected behavior

Krita should build.

### Metadata

nixpkgs @ c157bf1222949b63073821678cbef211d9b6129f

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170091
