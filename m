From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_telegram-desktop:_4.8.4_=E2=86=92_4.9.9?=
Date: Thu, 21 Sep 2023 21:28:17 +0000
Message-ID: <256568.c1730327209@nixpkgs.nixlore.dev>
In-Reply-To: <256568@nixpkgs.nixlore.dev>
References: <256568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256568#issuecomment-1730327209
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[279/1330] Building CXX object Telegram/CMakeFiles/td_scheme.dir/gen/scheme.cpp.o
ninja: build stopped: subcommand failed.
error: builder for '/nix/store/l4a03yx9ls9kby21ldm254v124r1llaq-telegram-desktop-4.8.4.drv' failed with exit code 1;
       last 10 log lines:
       > /build/source/Telegram/lib_base/base/platform/linux/base_linux_glibmm_helper.h:66:7: error: redefinition of 'class Glib::Variant<long long unsigned int>'
       >    66 | class Variant<UInt64Helper> : public VariantBase {
       >       |       ^~~~~~~~~~~~~~~~~~~~~
       > /nix/store/g5inrx6if9ncrw5aqgdgp44w566z8dfg-glibmm-2.78.0-dev/include/glibmm-2.68/glibmm/variant_basictypes.h:778:18: note: previous definition of 'class Glib::Variant<long long unsigned int>'
       >   778 | class GLIBMM_API Variant<unsigned long long> : public VariantBase
       >       |                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~
       > [277/1330] Building CXX object Telegram/lib_base/CMakeFiles/lib_base.dir/base/platform/linux/base_layout_switch_linux.cpp.o
       > [278/1330] Building CXX object Telegram/lib_storage/CMakeFiles/lib_storage.dir/cmake_pch.hxx.gch
       > [279/1330] Building CXX object Telegram/CMakeFiles/td_scheme.dir/gen/scheme.cpp.o
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/l4a03yx9ls9kby21ldm254v124r1llaq-telegram-desktop-4.8.4.drv'.
```
This is the error on staging_next + gnome that bumping fixes.
