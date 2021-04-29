From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcap: 2.48 -> 2.49
Date: Thu, 29 Apr 2021 21:54:21 +0000
Message-ID: <121203.c829620683@nixpkgs.nixlore.dev>
In-Reply-To: <121203@nixpkgs.nixlore.dev>
References: <121203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121203#issuecomment-829620683
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121203` at 85d125ee run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  785 packages marked as broken and skipped:

- adobe-reader
- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- adoptopenjdk-jre-openj9-bin-13
- adoptopenjdk-jre-openj9-bin-14
- adoptopenjdk-openj9-bin-13
- adoptopenjdk-openj9-bin-14
- agdaPackages.iowa-stdlib
- ...

  46 packages failed to build:

- SDL <https://gist.github.com/d0ecea2dd452379a5355d68cab8120c0>
- at-spi2-atk <https://gist.github.com/e89c36e9c7af1ca8ad29aa39a1c1d69e>
- at-spi2-core <https://gist.github.com/8303a59e6afd73a697ff5b70b9bd9829>
- avahi <https://gist.github.com/f302b7c092e839e6be228db7213b3561>
- beefi <https://gist.github.com/2f5e63ab05291a8eab0d3560b84b108a>
- cryptsetup <https://gist.github.com/3eabef5aface73579ee6feaad6c4f4a8>
- cups <https://gist.github.com/def69a87487879e20fa8c0a6b1fb9a72>
- dbus <https://gist.github.com/18410e0e2cb5357588c67308e5289e4d>
- dbus-glib <https://gist.github.com/79b0f383e3ef11aeb5e11e16e2528956>
- dconf <https://gist.github.com/06e87644a32d0b8760d09307068d5d0b> (gnome3.dconf ,xfce.dconf)
- dnsmasq <https://gist.github.com/759bfb93a30f208b23454f50c931cfa5>
- fluidsynth <https://gist.github.com/7b6045d4eccf5d0f7207ff6967c41149>
- libgudev <https://gist.github.com/5284e84f53010d1ff43e4146c724b79e> (gnome3.libgudev)
- libsecret <https://gist.github.com/5552ddd9c6a7636a73ba46d56be09345> (gnome3.libsecret)
- tracker <https://gist.github.com/16ff26115212052268dec38475744958> (gnome3.tracker)
- hexdump <https://gist.github.com/bcc1ef2531e164385276476a86beeed8> (unixtools.hexdump)
- hidapi <https://gist.github.com/3be98b636becc9ff96b3246e1490caf1>
- joycond <https://gist.github.com/f3b573ddf056738aebb00e1eea2e3e0c>
- libatasmart <https://gist.github.com/580e49e639c775516159996f0f132c83>
- libdc1394 <https://gist.github.com/f3ac05f9d5da2436fcf16e00d0b07ca3>
- libfido2 <https://gist.github.com/e07d19fe6b89ce3b3e074c8c19a4512b>
- libinput <https://gist.github.com/f66e5f4b6370dd6e0791e3310ce7df02>
- libjack2 <https://gist.github.com/9ff51b65b4141425098ee3b3202a5531>
- libmanette <https://gist.github.com/888a11375d908ab8a77ec0afee8a4d9a>
- libmbim <https://gist.github.com/a20fc53334cd2c258f86bba18eeab70d>
- libpulseaudio <https://gist.github.com/dba6d86d1113bd8f8e25612c70b240e3> (libpulseaudio-vanilla)
- libudev0-shim <https://gist.github.com/012039597f2e8bfbb546959f6596ec81>
- libusb-compat-0_1 <https://gist.github.com/6ecde6a1d63b9e9c89322b376b81ae2c>
- libusb1 <https://gist.github.com/58fbfd3526885e89157e50d112cd2154>
- libwacom <https://gist.github.com/9f203199a2de073ed042801c7d0b2c98>
- lvm2 <https://gist.github.com/788b1f45c3dc2f7c570dd76761298693>
- mdadm <https://gist.github.com/aa0e50e70ba555fd8bfb84e051260b7c> (mdadm4)
- media-player-info <https://gist.github.com/3a12de67700dbc95b468c793431e4b6c>
- mount <https://gist.github.com/ce5cce191ed4a263b6d1a28e9110f249> (unixtools.mount)
- openal <https://gist.github.com/f9fd8c7b03f0087dbfd0527e77118e47> (openalSoft)
- openssh <https://gist.github.com/737173c8f76f14065ecea6e3da359060>
- pmutils <https://gist.github.com/40e7c35372736eaa99afdb88e8441d94>
- procps <https://gist.github.com/62bf9016288d82be81b7690a6d202793>
- ps <https://gist.github.com/6c2ae2577d2b50c757ba195385ee9a30> (unixtools.ps)
- python38Packages.dbus-python <https://gist.github.com/2792f5e8a4c1a6329ad8b029b5f812af>
- python38Packages.pyudev <https://gist.github.com/bb73e715fb1873707fa5d6ea04e01fbc>
- scrolls <https://gist.github.com/5e73f14fe35c20f96b343bb9e3eb5f18>
- udev <https://gist.github.com/ae067d83e2a100673185e4dcf9da1b63> (systemd)
- systemdMinimal <https://gist.github.com/5d476e0a3c67f8c3a99477b979456c8f>
- util-linux <https://gist.github.com/1d98aad3e2c282277c0f3371dd8aecfd> (util-linuxCurses)
- wrapGAppsNoGuiHook <https://gist.github.com/3d088096b8b3155b2b0c38f7648cb72e>

  10531 packages skipped due to time constraints:

- AusweisApp2
- CHOWTapeModel
- DisnixWebService
- EBTKS
- EmptyEpsilon
- Fabric (python38Packages.Fabric)
- MIDIVisualizer
- MMA
- OSCAR
- OVMF
- ...

  4 packages built successfully:

- bubblewrap
- gst_all_1.gstreamer
- iputils
- libcap

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/libcap/default.nix:58:3:
```
   |
58 |   meta = {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
