From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtwebengine: fix Qt version number in cmake
Date: Wed, 31 Mar 2021 10:20:57 +0000
Message-ID: <118084.c810953931@nixpkgs.nixlore.dev>
In-Reply-To: <118084@nixpkgs.nixlore.dev>
References: <118084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118084#issuecomment-810953931
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't have the computing power to test this though.

I do and it fails to build but I am unsure if this is an error on my side.

```
       > /nix/store/5s812h9jxlqmwyx3x4abs74167hqnm8p-qtbase-5.15.2-dev/bin/qmake -install qinstall /build/source/lib/cmake/Qt5PdfWidgets/Qt5PdfWidgetsConfig.cmake /nix/store/dy6bnvkmxdm3v81w19bm5cf2nbghvpxs-qtwebengine-5.15.3-a059e74/lib/cmake/Qt5PdfWidgets/Qt5PdfWidgetsConfig.cmake
       > /nix/store/5s812h9jxlqmwyx3x4abs74167hqnm8p-qtbase-5.15.2-dev/bin/qmake -install qinstall /build/source/lib/cmake/Qt5PdfWidgets/Qt5PdfWidgetsConfigVersion.cmake /nix/store/dy6bnvkmxdm3v81w19bm5cf2nbghvpxs-qtwebengine-5.15.3-a059e74/lib/cmake/Qt5PdfWidgets/Qt5PdfWidgetsConfigVersion.cmake
       > make[2]: Leaving directory '/build/source/src/pdfwidgets'
       > make[1]: Leaving directory '/build/source/src'
       > sed: no input files
       For full logs, run 'nix log /nix/store/36v1q1pyahaga8nmpc5fzlkhphcaf4dm-qtwebengine-5.15.3-a059e74.drv'.
```
