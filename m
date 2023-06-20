From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt5: 5.15.8 -> 5.15.9
Date: Tue, 20 Jun 2023 07:33:50 +0000
Message-ID: <225336.c1598267813@nixpkgs.nixlore.dev>
In-Reply-To: <225336@nixpkgs.nixlore.dev>
References: <225336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225336#issuecomment-1598267813
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update broke the `tbe` package. Any idea about how to fix it?

Relevant log: https://hydra.nixos.org/build/217476919

```
[  1%] Generating .lupdate/tbe_be.ts.stamp
QFSFileEngine::open: No file name specified
lupdate error: List file '' is not readable.
make[2]: *** [i18n/CMakeFiles/translations.dir/build.make:177: i18n/.lupdate/tbe_be.ts.stamp] Error 1
```
