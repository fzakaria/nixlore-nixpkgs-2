From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qFlipper: Add plugins to runpath
Date: Thu, 15 Aug 2024 10:10:59 +0000
Message-ID: <206463.c2291017496@nixpkgs.nixlore.dev>
In-Reply-To: <206463@nixpkgs.nixlore.dev>
References: <206463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206463#issuecomment-2291017496
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uff... I guess I've never merged this because I didn't experience problems with -cli, and kind of brushed it away. Can you elaborate a little bit?

Also, rn I don't see it in needed:
```
patchelf --print-needed ./result/bin/.qFlipper-cli-wrapped 
libusb-1.0.so.0
libz.so.1
libQt5SerialPort.so.5
libQt5Network.so.5
libQt5Core.so.5
libstdc++.so.6
libm.so.6
libgcc_s.so.1
libpthread.so.0
libc.so.6
```

Does this deprecate this PR?
