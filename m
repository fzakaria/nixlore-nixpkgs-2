From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mbrola: init at 3.3
Date: Tue, 08 Dec 2020 17:05:58 +0000
Message-ID: <93401.c740767090@nixpkgs.nixlore.dev>
In-Reply-To: <93401@nixpkgs.nixlore.dev>
References: <93401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93401#issuecomment-740767090
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now it's properly rebased. I have also tested it again.

```
builder for '/nix/store/l5wz7zhwvbnzkqyc24cgx1sciickh8yh-chromium-unwrapped-89.0.4343.0.drv' failed with exit code 1; last 10 log lines:
  tar: chromium-89.0.4343.0/third_party/libphonenumber/dist/resources/geocoding/pt/244.txt: Cannot write: No space left on device
  tar: chromium-89.0.4343.0/third_party/libphonenumber/dist/resources/geocoding/pt/245.txt: Cannot write: No space left on device
  tar: chromium-89.0.4343.0/third_party/libphonenumber/dist/resources/geocoding/pt/351.txt: Cannot write: No space left on device
  tar: chromium-89.0.4343.0/third_party/libphonenumber/dist/resources/geocoding/pt/239.txt: Cannot write: No space left on device
  tar: chromium-89.0.4343.0/third_party/libphonenumber/dist/resources/geocoding/pt/55.txt: Cannot write: No space left on device
  tar: chromium-89.0.4343.0/third_party/libphonenumber/dist/resources/geocoding/de/32.txt: Cannot write: No space left on device
  tar: chromium-89.0.4343.0/third_party/libphonenumber/dist/resources/geocoding/de/49.txt: Cannot write: No space left on device
  tar: chromium-89.0.4343.0/third_party/libphonenumber/dist/resources/geocoding/de/41.txt: Cannot write: No space left on device
  tar: Exiting with failure status due to previous errors
  do not know how to unpack source archive /nix/store/3ywbdy67xqisia5k3i7y8f0l0dr2p3c9-chromium-89.0.4343.0.tar.xz
cannot build derivation '/nix/store/i3hqazyipf7hng1mkbdhbk4fnv5agw14-chromium-dev-89.0.4343.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3728zpgs9viid2dphlyviczpk1j7nvdh-env.drv': 6 dependencies couldn't be built
[32 built (6 failed), 560 copied (7160.8 MiB), 3410.5 MiB DL]
error: build of '/nix/store/3728zpgs9viid2dphlyviczpk1j7nvdh-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/93401
6 packages failed to build:
chromium chromiumBeta chromiumDev navit tts ungoogled-chromium

13 packages built:
dasher direwolf espeak gnome3.orca google-chrome google-chrome-beta google-chrome-dev mbrola pantheon.elementary-session-settings python37Packages.phonemizer python38Packages.phonemizer python39Packages.phonemizer speechd
```
