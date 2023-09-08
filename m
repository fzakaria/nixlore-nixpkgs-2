From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.python-rtmidi: Fix build on darwin
Date: Fri, 08 Sep 2023 01:34:39 +0000
Message-ID: <253772.c1710957287@nixpkgs.nixlore.dev>
In-Reply-To: <253772@nixpkgs.nixlore.dev>
References: <253772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253772#issuecomment-1710957287
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 253772` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- ledfx
- ledfx.dist

  14 packages failed to build:

- cantoolz
- cantoolz.dist
- pianotrans
- pianotrans.dist
- python310Packages.mido
- python310Packages.mido.dist
- python310Packages.piano-transcription-inference
- python310Packages.piano-transcription-inference.dist
- python310Packages.python-rtmidi
- python310Packages.python-rtmidi.dist
- python311Packages.mido
- python311Packages.mido.dist
- python311Packages.python-rtmidi
- python311Packages.python-rtmidi.dist

ERROR: Dependency "appleframeworks" not found, tried framework
```
error: builder for '/nix/store/llnliya0x4mmf1s2z156vk0gjiff1vq5-python3.10-python-rtmidi-1.5.5.drv' failed with exit code 1;
       last 10 log lines:
       > Run-time dependency jack found: NO (tried pkgconfig, framework and cmake)
       > Run-time dependency jack found: NO (tried pkgconfig, framework and cmake)
       > ../../meson.build:24: WARNING: No version of JACK found, which is recent enough (jack2>=1.9.11 or jack1>=0.125.0)
       > Run-time dependency appleframeworks found: NO (tried framework)
       >
       > ../../meson.build:56:19: ERROR: Dependency "appleframeworks" not found, tried framework
       >
       > A full log can be found at /private/tmp/nix-build-python3.10-python-rtmidi-1.5.5.drv-0/python_rtmidi-1.5.5/.mesonpy-ggh26dfe/build/meson-logs/meson-log.txt
       > 
       > ERROR Backend subprocess exited when trying to invoke build_wheel
```
