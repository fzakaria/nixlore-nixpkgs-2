From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg_5: 5.0.1 -> 5.1
Date: Sat, 23 Jul 2022 14:52:14 +0000
Message-ID: <182510.c1193137770@nixpkgs.nixlore.dev>
In-Reply-To: <182510@nixpkgs.nixlore.dev>
References: <182510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182510#issuecomment-1193137770
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
builder for '/nix/store/sihd6b4mnibpfr1rcjjp25plhshvw75d-ffmpeg-full-5.1.drv' failed with exit code 2; last 10 log lines:
  CC  tests/api/api-threadmessage-test.o
  STRIP      tests/checkasm/x86/checkasm.o
  skipping strip -x tests/checkasm/x86/checkasm.o
  CC    tests/api/api-flac-test.o
  CC  tests/api/api-seek-test.o
  HOSTCC      tests/audiogen.o
  HOSTCC       tests/videogen.o
  fate-imf-cpl-with-repeat requires external samples and SAMPLES not specified
  make: *** [tests/Makefile:285: fate-imf-cpl-with-repeat] Error 1
  make: *** Waiting for unfinished jobs....
```
