From: "DKurilo" <DKurilo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireshark on MacOS
Date: Mon, 20 Nov 2023 03:25:46 +0000
Message-ID: <103944.c1818169001@nixpkgs.nixlore.dev>
In-Reply-To: <103944@nixpkgs.nixlore.dev>
References: <103944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103944#issuecomment-1818169001
X-GitHub-Login: DKurilo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, if you start Wireshark from terminal like this:
```
/run/current-system/Applications/Wireshark.app/Contents/MacOS/Wireshark
```
it will show error about plugins, but it wil start capturing packets but in terminal there are errors like:
```
dyld[36997]: Library not loaded: @rpath/libwsutil.14.dylib
  Referenced from: <no uuid> /nix/store/xdzmi2f0lw0flgmf3r2h0bg2gxr5vmd1-wireshark-qt-4.0.10/Applications/Wireshark.app/Contents/MacOS/extcap/.wifidump-wrapped
  Reason: tried: '/tmp/nix-build-wireshark-qt-4.0.10.drv-0/source/build/run/libwsutil.14.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/tmp/nix-build-wireshark-qt-4.0.10.drv-0/source/build/run/libwsutil.14.dylib' (no such file), '/System/Library/Frameworks/libwsutil.14.dylib' (no such file, not in dyld cache), '/System/Volumes/Preboot/Cryptexes/OS/System/Library/Frameworks/libwsutil.14.dylib' (no such file), '/tmp/nix-build-wireshark-qt-4.0.10.drv-0/source/build/run/libwsutil.14.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/tmp/nix-build-wireshark-qt-4.0.10.drv-0/source/build/run/libwsutil.14.dylib' (no such file), '/System/Library/Frameworks/libwsutil.14.dylib' (no such file, not in dyld cache), '/System/Volumes/Preboot/Cryptexes/OS/System/Library/Frameworks/libwsutil.14.dylib' (no such file), '/usr/local/lib/libwsutil.14.dylib' (no such file), '/usr/lib/libwsutil.14.dylib' (no such file, not in dyld cache)
dyld[36998]: Library not loaded: @rpath/libwiretap.13.dylib
  Referenced from: <no uuid> /nix/store/xdzmi2f0lw0flgmf3r2h0bg2gxr5vmd1-wireshark-qt-4.0.10/Applications/Wireshark.app/Contents/MacOS/extcap/.androiddump-wrapped
  Reason: tried: '/tmp/nix-build-wireshark-qt-4.0.10.drv-0/source/build/run/libwiretap.13.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/tmp/nix-build-wireshark-qt-4.0.10.drv-0/source/build/run/libwiretap.13.dylib' (no such file), '/System/Library/Frameworks/libwiretap.13.dylib' (no such file, not in dyld cache), '/System/Volumes/Preboot/Cryptexes/OS/System/Library/Frameworks/libwiretap.13.dylib' (no such file), '/tmp/nix-build-wireshark-qt-4.0.10.drv-0/source/build/run/libwiretap.13.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/tmp/nix-build-wireshark-qt-4.0.10.drv-0/source/build/run/libwiretap.13.dylib' (no such file), '/System/Library/Frameworks/libwiretap.13.dylib' (no such file, not in dyld cache), '/System/Volumes/Preboot/Cryptexes/OS/System/Library/Frameworks/libwiretap.13.dylib' (no such file), '/usr/local/lib/libwiretap.13.dylib' (no such file), '/usr/lib/libwiretap.13.dylib' (no such file, not in dyld cache)
```
I don't know if it can help somehow.
