From: "tanshihaj" <tanshihaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt5 applications broken on darwin
Date: Sun, 14 Aug 2022 10:01:51 +0000
Message-ID: <185615.c1214324652@nixpkgs.nixlore.dev>
In-Reply-To: <185615@nixpkgs.nixlore.dev>
References: <185615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185615#issuecomment-1214324652
X-GitHub-Login: tanshihaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wireshark, qt5.15, aarch64-darwin:
Launches with warning window `The plugin usbdump.so has no plugin_version symbol` and this messages in `stderr`:
```
...
dyld[35216]: Library not loaded: @rpath/libwsutil.13.dylib
  Referenced from: /nix/store/0244jj9cwb86sdl5bgcfs995nnz8sv5z-wireshark-qt-3.6.5/Applications/Wireshark.app/Contents/MacOS/extcap/.ciscodump-wrapped
  Reason: tried: '/tmp/nix-build-wireshark-qt-3.6.5.drv-0/wireshark-3.6.5/build/run/libwsutil.13.dylib' (no such file), '/nix/store/y5cp9q9h6p80mzbsijs00zxpi7g0lc9d-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/libwsutil.13.dylib' (no such file), '/tmp/nix-build-wireshark-qt-3.6.5.drv-0/wireshark-3.6.5/build/run/libwsutil.13.dylib' (no such file), '/nix/store/y5cp9q9h6p80mzbsijs00zxpi7g0lc9d-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/libwsutil.13.dylib' (no such file), '/usr/local/lib/libwsutil.13.dylib' (no such file), '/usr/lib/libwsutil.13.dylib' (no such file)
```
