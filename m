From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonlight-qt: Support darwin
Date: Fri, 30 Jun 2023 05:06:00 +0000
Message-ID: <239600.c1614134103@nixpkgs.nixlore.dev>
In-Reply-To: <239600@nixpkgs.nixlore.dev>
References: <239600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239600#issuecomment-1614134103
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyone knows why x86_64-darwin failed?

https://logs.ofborg.org/?key=nixos/nixpkgs.239600&attempt_id=f62e13f1-61b2-4db3-b6d9-2423479a2ae7
```
       > /nix/store/yq2ik7qk45ykqz2pa2dyf34j6jraghhl-apple-framework-AudioToolbox-11.0.0/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitProperties.h:55:10: fatal error: 'os/workgroup.h' file not found
       > #include <os/workgroup.h>
       >          ^~~~~~~~~~~~~~~~
       > 6 errors generated.
       > make[2]: *** [Makefile.Release:166: release/channel_layout.o] Error 1
       > make[2]: Leaving directory '/private/tmp/nix-build-moonlight-qt-4.3.1.drv-0/source/soundio'
       > make[1]: *** [Makefile:45: release] Error 2
       > make[1]: Leaving directory '/private/tmp/nix-build-moonlight-qt-4.3.1.drv-0/source/soundio'
       > make: *** [Makefile:157: sub-soundio-make_first] Error 2
       For full logs, run 'nix log /nix/store/9yj55x7b5pq0z5fy3zhg05iirj5b5gf1-moonlight-qt-4.3.1.drv'.
```
