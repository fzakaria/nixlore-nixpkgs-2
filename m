From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Runtime error: wireshark (x86_64-darwin only)
Date: Mon, 09 Oct 2023 23:24:53 +0000
Message-ID: <217303.c1754054131@nixpkgs.nixlore.dev>
In-Reply-To: <217303@nixpkgs.nixlore.dev>
References: <217303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217303#issuecomment-1754054131
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does build now. shark works fine but the GUI doesn't.
```
Unknown message from dumpcap reading header, try to show it as a string: dyld[49942]: Library not loaded: @rpath/libwiretap.13.dylib Referenced from: /nix/store/pzvgh26ybjyw7mlqdfj8l4ppxc3kkxzw-wireshark-qt-4.0.8/Applications/Wireshark.app/Contents/MacOS/.dumpcap-wrapped Reason: tried: '/tmp/nix-build-wireshark-qt-4.0.8.drv-0/source/build/run/libwiretap.13.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/tmp/nix-build-wireshark-qt-4.0.8.drv-0/source/build/run/libwiretap.13.dylib' (no such file), '/System/Library/Frameworks/libwiretap.13.dylib' (no such file, not in dyld cache), '/System/Volumes/Preboot/Cryptexes/OS/System/Library/Frameworks/libwiretap.13.dylib' (no such file), '/tmp/nix-build-wireshark-qt-4.0.8.drv-0/source/build/run/libwiretap.13.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/tmp/nix-build-wireshark-qt-4.0.8.drv-0/source/build/run/libwiretap.13.dylib' (no such file), '/System/Library/Frameworks/libwiretap.13.dylib' (no such file, not in dyld cache), '/System/Volumes/Preboot/Cryptexes/OS/System/Library/Frameworks/libwiretap.13.dylib' (no Child dumpcap process died: Abort
```
https://github.com/NixOS/nixpkgs/assets/29592775/35cea52f-ffd7-4009-b7ad-809a12cf1c4c
