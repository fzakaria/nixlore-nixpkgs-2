From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromiumBeta: Fix the build
Date: Tue, 25 Oct 2022 22:00:32 +0000
Message-ID: <197791.c1291188717@nixpkgs.nixlore.dev>
In-Reply-To: <197791@nixpkgs.nixlore.dev>
References: <197791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197791#issuecomment-1291188717
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `aarch64-linux` build did succeed :tada:: https://github.com/NixOS/nixpkgs/pull/197791/checks?check_run_id=9104061656

```
[...]
checking for references to /build/ in /nix/store/wfqiqlv374a8603mdj7ddvccayggcqpb-chromium-unwrapped-107.0.5304.62...
shrinking RPATHs of ELF executables and libraries in /nix/store/yq5w1ni29y5sxzb96vbakaf3703gyhhb-chromium-unwrapped-107.0.5304.62-sandbox
shrinking /nix/store/yq5w1ni29y5sxzb96vbakaf3703gyhhb-chromium-unwrapped-107.0.5304.62-sandbox/bin/__chromium-suid-sandbox
strip is /nix/store/nfh5bqdz2p50w260l840drnqgx43jad1-llvm-binutils-14.0.6/bin/strip
stripping (with command strip and flags -S) in  /nix/store/yq5w1ni29y5sxzb96vbakaf3703gyhhb-chromium-unwrapped-107.0.5304.62-sandbox/bin
patching script interpreter paths in /nix/store/yq5w1ni29y5sxzb96vbakaf3703gyhhb-chromium-unwrapped-107.0.5304.62-sandbox
checking for references to /build/ in /nix/store/yq5w1ni29y5sxzb96vbakaf3703gyhhb-chromium-unwrapped-107.0.5304.62-sandbox...
building '/nix/store/q230cmbnmfilx6kc11q6s6mpdq8akxwi-chromium-beta-107.0.5304.62.drv'...
'/nix/store/515p0f2r6c9lcrrw8apxpdmbzamh17f3-chromium-beta-107.0.5304.62-sandbox' -> '/nix/store/yq5w1ni29y5sxzb96vbakaf3703gyhhb-chromium-unwrapped-107.0.5304.62-sandbox'
/nix/store/dgxw1n0wd2x8cynir7x3y8d8wlkyc7xs-chromium-beta-107.0.5304.62
```
