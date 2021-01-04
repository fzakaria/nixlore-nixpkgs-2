From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: appimage-run changes the current working directory
Date: Mon, 04 Jan 2021 21:19:44 +0000
Message-ID: <108426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108426
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
appimage-run chdirs into the extracted appimage. This is problematic to run appimage with cli arguments which are relative paths

**To Reproduce**

```
$ wget https://github.com/AppImage/AppImageKit/releases/download/12/appimagetool-x86_64.AppImage
$ result/bin/appimage-run appimagetool-x86_64.AppImage --list appimagetool-x86_64.AppImage
Cannot open appimagetool-x86_64.AppImage: No such file or directory
```

**Expected behavior**
the command succeeds

**Additional context**
Will open a PR fixing this shortly

**Notify maintainers**



cc @bignaux @Mic92 @prusnak


**Metadata**
reproduced on 29f7ba6

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108426
