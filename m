From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gruut-ipa: 0.9.3 -> 0.10.0; gruut: 1.2.3 -> 1.3.0
Date: Fri, 23 Jul 2021 06:47:17 +0000
Message-ID: <131148.c885436166@nixpkgs.nixlore.dev>
In-Reply-To: <131148@nixpkgs.nixlore.dev>
References: <131148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131148#issuecomment-885436166
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is from tts:

```
builder for '/nix/store/0pgpacfqb0w4449ynkzlw8rhmia3nk38-tts-0.1.2.drv' failed with exit code 1; last 10 log lines:
  removing temp_build
  Finished executing setuptoolsBuildPhase
  installing
  Executing pipInstallPhase
  /build/source/dist /build/source
  Processing ./TTS-0.1.2-cp38-cp38-linux_x86_64.whl
  Requirement already satisfied: unidic-lite==1.0.8 in /nix/store/z75vmc26a23r8vy3h5xwz7cgrkqbzjxy-python3.8-unidic-lite-1.0.8/lib/python3.8/site-packages (from TTS==0.1.2) (1.0.8)
  Requirement already satisfied: tensorboardX in /nix/store/yc44hxn7pyrhf84qjl4gvrpsy4ywb6n2-python3.8-tensorboardx-2.2/lib/python3.8/site-packages (from TTS==0.1.2) (2.2)
  ERROR: Could not find a version that satisfies the requirement gruut[cs,de,es,fr,it,nl,pt,ru,sv]~=1.2.0 (from tts)
  ERROR: No matching distribution found for gruut[cs,de,es,fr,it,nl,pt,ru,sv]~=1.2.0
cannot build derivation '/nix/store/sa9whaxh53m55xxv4d8j0lx6a3g20p1y-review-shell.drv': 1 dependencies couldn't be built
error: build of '/nix/store/sa9whaxh53m55xxv4d8j0lx6a3g20p1y-review-shell.drv' failed
```
