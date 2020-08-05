From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: building jdk14 fails
Date: Wed, 05 Aug 2020 22:18:00 +0000
Message-ID: <93922.c669549775@nixpkgs.nixlore.dev>
In-Reply-To: <93922@nixpkgs.nixlore.dev>
References: <93922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93922#issuecomment-669549775
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

14.0.2 fails differently for me, but it fails.

```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/94403zyixykw7gqm6ri26did2kslpq2b-openjfx-modular-sdk-14-ga
shrinking /nix/store/94403zyixykw7gqm6ri26did2kslpq2b-openjfx-modular-sdk-14-ga/modules_libs/javafx.graphics/libjavafx_font_pango.so
shrinking /nix/store/94403zyixykw7gqm6ri26did2kslpq2b-openjfx-modular-sdk-14-ga/modules_libs/javafx.graphics/libjavafx_font_freetype.so
shrinking /nix/store/94403zyixykw7gqm6ri26did2kslpq2b-openjfx-modular-sdk-14-ga/modules_libs/javafx.graphics/libprism_es2.so
shrinking /nix/store/94403zyixykw7gqm6ri26did2kslpq2b-openjfx-modular-sdk-14-ga/modules_libs/javafx.graphics/libjavafx_iio.so
shrinking /nix/store/94403zyixykw7gqm6ri26did2kslpq2b-openjfx-modular-sdk-14-ga/modules_libs/javafx.graphics/libglassgtk3.so
shrinking /nix/store/94403zyixykw7gqm6ri26did2kslpq2b-openjfx-modular-sdk-14-ga/modules_libs/javafx.graphics/libglassgtk2.so
shrinking /nix/store/94403zyixykw7gqm6ri26did2kslpq2b-openjfx-modular-sdk-14-ga/modules_libs/javafx.graphics/libglass.so
shrinking /nix/store/94403zyixykw7gqm6ri26did2kslpq2b-openjfx-modular-sdk-14-ga/modules_libs/javafx.graphics/libprism_sw.so
shrinking /nix/store/94403zyixykw7gqm6ri26did2kslpq2b-openjfx-modular-sdk-14-ga/modules_libs/javafx.graphics/libprism_common.so
shrinking /nix/store/94403zyixykw7gqm6ri26did2kslpq2b-openjfx-modular-sdk-14-ga/modules_libs/javafx.graphics/libjavafx_font.so
shrinking /nix/store/94403zyixykw7gqm6ri26did2kslpq2b-openjfx-modular-sdk-14-ga/modules_libs/javafx.graphics/libdecora_sse.so
shrinking /nix/store/94403zyixykw7gqm6ri26did2kslpq2b-openjfx-modular-sdk-14-ga/modules_libs/javafx.media/libavplugin.so
shrinking /nix/store/94403zyixykw7gqm6ri26did2kslpq2b-openjfx-modular-sdk-14-ga/modules_libs/javafx.media/libjfxmedia.so
shrinking /nix/store/94403zyixykw7gqm6ri26did2kslpq2b-openjfx-modular-sdk-14-ga/modules_libs/javafx.media/libgstreamer-lite.so
shrinking /nix/store/94403zyixykw7gqm6ri26did2kslpq2b-openjfx-modular-sdk-14-ga/modules_libs/javafx.media/libfxplugins.so
shrinking /nix/store/94403zyixykw7gqm6ri26did2kslpq2b-openjfx-modular-sdk-14-ga/modules_libs/javafx.web/libjfxwebkit.so
strip is /nix/store/a759kbr0kgccsxl6lfx0xv5i3c9x9bw9-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/94403zyixykw7gqm6ri26did2kslpq2b-openjfx-modular-sdk-14-ga/.
patching script interpreter paths in /nix/store/94403zyixykw7gqm6ri26did2kslpq2b-openjfx-modular-sdk-14-ga
checking for references to /build/ in /nix/store/94403zyixykw7gqm6ri26did2kslpq2b-openjfx-modular-sdk-14-ga...
output '/nix/store/94403zyixykw7gqm6ri26did2kslpq2b-openjfx-modular-sdk-14-ga' is not allowed to refer to the following paths:
  /nix/store/qkkif6z2wsn4gqqjsgk9s475lq3s1dhc-openjdk-headless-11.0.8+10
cannot build derivation '/nix/store/jlk76wr42qg133x1b0qpvqdhdqr6ki3v-openjdk-14.0.2-ga.drv': 1 dependencies couldn't be built
```

So maybe let's open a new issue?
