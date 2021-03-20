From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-20.09] popt: 1.16 -> 1.18
Date: Sat, 20 Mar 2021 11:52:29 +0000
Message-ID: <117020.c803297147@nixpkgs.nixlore.dev>
In-Reply-To: <117020@nixpkgs.nixlore.dev>
References: <117020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117020#issuecomment-803297147
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117020` at ebb2c84e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  809 packages marked as broken and skipped:

- Literate
- OVMF-CSM
- agdaPackages.iowa-stdlib
- aldor
- ams-lv2
- anki
- ankisyncd
- apostrophe
- appleseed
- arora
- ...

  7333 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- EmptyEpsilon
- MMA
- OVMF
- OVMF-secureBoot
- R
- SDL
- SDL2
- SDL2_gfx
- ...

  28 packages built successfully:

- avahi <https://gist.github.com/3074a0edd36566059d0b4b9eaf647d6a>
- cryptsetup <https://gist.github.com/2511d3e6f39f6f3f112f33c634e91264>
- cups <https://gist.github.com/d666f46b62a1db67324037d61ce9891b>
- dbus <https://gist.github.com/6c8408a66586a8e61f8ca17ae4c0ab7a>
- dbus-glib <https://gist.github.com/4876198d43419b03530b8df6bfde71db>
- dnsmasq <https://gist.github.com/de95c850856eb90a203205d901223ff4>
- fluidsynth <https://gist.github.com/cfcb73c460589bfc4891dd6a4b981a92>
- hidapi <https://gist.github.com/8efb324fc3f627d7c6a7008a0acf8393>
- iputils <https://gist.github.com/c799cb9cd6b26c0e1a77a5cff586a57a>
- libatasmart <https://gist.github.com/f3ebf8d67f78627bcdd9f44528667107>
- libdc1394 <https://gist.github.com/9662311f231521e6af37232404cb232a>
- libdv <https://gist.github.com/d1b8491e7a68e829b41b5fb5fa205826>
- libfido2 <https://gist.github.com/75485c9ccfacde21a96235f78727ceb3>
- libjack2 <https://gist.github.com/8f264235aca69f6228fd766efe0425bd>
- libpulseaudio <https://gist.github.com/30ef1c08db6352f5bbbb8438890e9ee4> (libpulseaudio-vanilla)
- libusb-compat-0_1 <https://gist.github.com/87c4d609216f8cd7dfdcb8b94455e494>
- libusb1 <https://gist.github.com/5c79a901305e83c9fd6785c8614dd5e4>
- media-player-info <https://gist.github.com/10f5563b6d4765a7d3d0a0cbad96468a>
- newt <https://gist.github.com/ae3c606bc7aaac55215c372dc90c46d1>
- openal <https://gist.github.com/c0490a69675011a364d1ff6e0d7d8846> (openalSoft)
- openssh <https://gist.github.com/b031e2e216a669e1fe9539e6d14f3185>
- pcsclite <https://gist.github.com/8df2bcfc6dd07ad9e8e104b61ba3652d>
- popt <https://gist.github.com/2bf7e0bcc0e0363239856263a0c91a0c>
- procps <https://gist.github.com/459461393c59b5880df556e4fc799040>
- python38Packages.pyudev <https://gist.github.com/7e82145db0d0e0ac2597ef71596958df>
- rsync <https://gist.github.com/ed000b58ec763913d1dfbfee905b5cac>
- udev <https://gist.github.com/c528cb045cd61e5ca23427377eb1340f> (systemd)
- xfce.dconf <https://gist.github.com/5496b98fadf23d8af89d10c5a522a307>

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/popt/default.nix:19:3:
```
   |
19 |   meta = with stdenv.lib; {
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/popt/default.nix:13:5:
```
   |
13 |     ./1.16-cygwin.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/popt/default.nix:14:5:
```
   |
14 |     ./1.16-vpath.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 117020` at ebb2c84e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  905 packages marked as broken and skipped:

- Literate
- adobe-reader
- agdaPackages.iowa-stdlib
- aldor
- aliceml
- appleseed
- arora
- autotrace
- avian
- avxsynth
- ...

  9422 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- EmptyEpsilon
- MMA
- OVMF
- OVMF-CSM
- OVMF-secureBoot
- R
- SDL
- SDL2
- ...

  28 packages built successfully:

- avahi <https://gist.github.com/3ad0823cf3626bdfe8ac1b82cafe58bd>
- cryptsetup <https://gist.github.com/eb0280e040a3953258da5c9825a24f19>
- cups <https://gist.github.com/848541e9fa02786fed67f014caf4e780>
- dbus <https://gist.github.com/6dbc87fd6ce110ca6843a0e3a4901ba6>
- dbus-glib <https://gist.github.com/bb93aaf0e3c6a8f268f48d671ca229b1>
- dnsmasq <https://gist.github.com/cc172f702cd38a9e659ea3694a5af349>
- fluidsynth <https://gist.github.com/e0a7640fd84e180a371e5a380a3b9372>
- hidapi <https://gist.github.com/f193a29ec5efaa21abd40750d1a2dd34>
- iputils <https://gist.github.com/de18e492bf7450dbe739cab365afb290>
- libatasmart <https://gist.github.com/d72ca5cbca84ab6f8fcac6460edb447d>
- libdc1394 <https://gist.github.com/5b9ed078bad0e03c1e8db40cbe4143dd>
- libdv <https://gist.github.com/46239c4125c362bc229bde990b23e29f>
- libfido2 <https://gist.github.com/4b13ae8dc40ac36d16bbf34d069a3458>
- libjack2 <https://gist.github.com/ccaf8f88c19e30828a90294733d8647c>
- libpulseaudio <https://gist.github.com/2c59210e749198d3c7125fc2667fc573> (libpulseaudio-vanilla)
- libusb-compat-0_1 <https://gist.github.com/fc325c3dbfbcaf51515685135191b0f1>
- libusb1 <https://gist.github.com/4cd8562dee84fd46766a5169dfc4bb85>
- media-player-info <https://gist.github.com/1bb211b217f752ccf4f581ad90bade7a>
- newt <https://gist.github.com/a1466267a9920c3af6b7b80597cb112f>
- openal <https://gist.github.com/72879dd216a56dd0eb14b4e168034f4b> (openalSoft)
- openssh <https://gist.github.com/f3694041fd67e2a1516223e65d2e03a2>
- pcsclite <https://gist.github.com/82b7ca9173da855a489f5dbfb62b97f5>
- popt <https://gist.github.com/c4841ff08313f4edb0e456c2188a18e1>
- procps <https://gist.github.com/396a382babbf57438cbec668ab2d672d>
- python38Packages.pyudev <https://gist.github.com/d331da409380db56d7736ec421e70b06>
- rsync <https://gist.github.com/4252350bfa980b16143b3ad553e6f9f2>
- udev <https://gist.github.com/6abdc5be3675eed336b338cfd6362c1d> (systemd)
- xfce.dconf <https://gist.github.com/c550708b6753bc275c41fcb23a5b5964>

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/popt/default.nix:19:3:
```
   |
19 |   meta = with stdenv.lib; {
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/popt/default.nix:13:5:
```
   |
13 |     ./1.16-cygwin.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/popt/default.nix:14:5:
```
   |
14 |     ./1.16-vpath.patch
   |     ^
```
