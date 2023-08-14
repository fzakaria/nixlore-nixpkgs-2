From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluffychat: 1.12.1 -> 1.13.0
Date: Mon, 14 Aug 2023 07:29:45 +0000
Message-ID: <249056.c1676817127@nixpkgs.nixlore.dev>
In-Reply-To: <249056@nixpkgs.nixlore.dev>
References: <249056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249056#issuecomment-1676817127
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build fails with
```
fluffychat> [        ] /nix/store/fm1xq4f3g48k1mmwl6qg9jc3ipgfsk1x-binutils-2.40/bin/ld: warning: libgbm.so.1, needed by /build/source/linux/flutter/ephemeral/.plugin_symlinks/flutter_webrtc/linux/../third_party/libwebrtc/lib/linux-x64/libwebrtc.so, not found (try using -rpath or -rpath-link)
fluffychat> [        ] /nix/store/fm1xq4f3g48k1mmwl6qg9jc3ipgfsk1x-binutils-2.40/bin/ld: warning: libdrm.so.2, needed by /build/source/linux/flutter/ephemeral/.plugin_symlinks/flutter_webrtc/linux/../third_party/libwebrtc/lib/linux-x64/libwebrtc.so, not found (try using -rpath or -rpath-link)
```
