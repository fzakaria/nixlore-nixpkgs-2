From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpkg: add setup-hook for unpacking .deb files
Date: Mon, 10 Apr 2023 19:08:50 +0000
Message-ID: <225504.c1502195625@nixpkgs.nixlore.dev>
In-Reply-To: <225504@nixpkgs.nixlore.dev>
References: <225504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225504#issuecomment-1502195625
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7 packages marked as broken and skipped:
binance breitbandmessung clockify etcher fahcontrol googleearth-pro unifi-video

8 packages failed to build:
ciscoPacketTracer7 ciscoPacketTracer8 ideamaker insync-v3 ocenaudio pdfstudio2022 pdfstudioviewer upwork

153 packages built:
alfaview apkg apkg.dist appgate-sdp apt armcord aws-workspaces bdf2psf beyond-identity bisq-desktop bitscope.chart bitscope.console bitscope.display bitscope.dso bitscope.logic bitscope.meter bitscope.proto bitscope.server bitwig-studio bitwig-studio1 bitwig-studio2 bitwig-studio3 bl
ackfire bluemail brave cargo-deb cinny-desktop clash-verge cloudflare-warp cups-brother-hl1110 cups-brother-hl1210w cups-brother-hl3140cw cups-brother-hll2340dw cups-brother-hll2350dw cups-brother-hll2375dw cups-brother-mfcl2750dw dcp9020cdw-cupswrapper dcp9020cdwlpr debian-devscript
s debootstrap distrobuilder dpkg edgetpu-compiler enpass epson-alc1100 exodus expressvpn fahclient fahviewer feishu figma-linux fxlinuxprint fxlinuxprintutil gitter gohufont hakuneko headset hll2390dw-cups holochain-launcher hydra_unstable hyper insomnia ipscan jibri jicofo jitsi-mee
t-prosody jitsi-videobridge join-desktop keeweb kodelife koreader lightworks mailspring marvin mblock-mlink mfc5890cncupswrapper mfc5890cnlpr mfc9140cdncupswrapper mfc9140cdnlpr mfcj470dw-cupswrapper mfcj470dwlpr mfcj6510dw-cupswrapper mfcj6510dwlpr mfcl2700dncupswrapper mfcl2720dwcu
pswrapper mfcl2720dwlpr mfcl2740dwcupswrapper mfcl2740dwlpr mfcl3770cdwcupswrapper mfcl3770cdwlpr mfcl8690cdwcupswrapper mfcl8690cdwlpr molly-guard mongodb-compass morgen mullvad-vpn networkaudiod odafileconverter onlyoffice-bin onlyoffice-documentserver opentabletdriver opera pantum
-driver parsec-bin pcsc-safenet pdfstudio2021 picoscope pixeluvo plex plexRaw plexRaw.basedb polar-bookshelf polar-bookshelf1 qq quickgui rescuetime runescape signal-desktop signal-desktop-beta signumone-ks simplenote skypeforlinux slack sslmate-agent staruml synology-drive-client te
ams terra-station tetrio-desktop thedesk threema-desktop tidal-hifi tonelib-gfx tonelib-jam tonelib-metal tonelib-noisereducer tonelib-zoom touchosc trillian-im twingate unifi unifi5 unifi6 unifiLTS unigine-superposition unityhub unixODBCDrivers.msodbcsql17 unixODBCDrivers.redshift u
w-ttyp0 viber vivaldi-ffmpeg-codecs wire-desktop yesplaymusic


failures unrelated

```
       >   nix-store --add-fixed sha256 CiscoPacketTracer_820_Ubuntu_64bit.deb
       > or
       >   nix-prefetch-url --type sha256 file:///path/to/CiscoPacketTracer_820_Ubuntu_64bit.deb
       >
       > ***
       >
       For full logs, run 'nix log /nix/store/gga26cvmg1hh20gidngv3ycmhdpxwcwz-CiscoPacketTracer_820_Ubuntu_64bit.deb.drv'.
error: 1 dependencies of derivation '/nix/store/d98y453cyknfpph47ph6qpg0nccv61cp-PacketTracer8Drv.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5j20lmz3sp80d2nr0psfb3j0dsrrd6k4-cisco-pt8.desktop.desktop.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lxk5mhirr0ijvab0wff88bhzwdr2f7jq-packettracer8-init.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vhg992vxkaq2v0489hfyvmd3glsi66c4-packettracer8.drv' failed to build
error: 2 dependencies of derivation '/nix/store/8yp76axvc4pky3dhlpmghpwfj2qbdbb2-packettracer8.drv' failed to build
error: 2 dependencies of derivation '/nix/store/j7nvpmqmj53bvxkpr70iv2ij9b5piqj3-ciscoPacketTracer8-8.2.0.drv' failed to build
error: builder for '/nix/store/6hxdlckv3bypvg16ywhiycp9c09nzf43-PacketTracer_731_amd64.deb.drv' failed with exit code 1;
       last 11 log lines:
       >
       > ***
       > Unfortunately, we cannot download file PacketTracer_731_amd64.deb automatically.
       > Please go to https://www.netacad.com to download it yourself, and add it to the Nix store
       > using either
       >   nix-store --add-fixed sha256 PacketTracer_731_amd64.deb
       > or
       >   nix-prefetch-url --type sha256 file:///path/to/PacketTracer_731_amd64.deb
       >
       > ***
       >
       For full logs, run 'nix log /nix/store/6hxdlckv3bypvg16ywhiycp9c09nzf43-PacketTracer_731_amd64.deb.drv'.
error: 1 dependencies of derivation '/nix/store/g9c77w6a7hbfchbz2jgkzv2wpk9h80br-PacketTracer7drv.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3vjvpw6iqxxbv9b0b34v6dfm94f836qs-cisco-pt7.desktop.desktop.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dqkhriw166dq5pss5mb7qylnd0w3if76-packettracer7-init.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xhl08jkyxq5xq50gq5m8a6djn8qdqg7d-packettracer7.drv' failed to build
error: 1 dependencies of derivation '/nix/store/82y4281jzns8k18zm0lwkdzy6mlabhba-packettracer7.drv' failed to build
error: 2 dependencies of derivation '/nix/store/3w84f0fz90sfv09x0slbwf9cgdfkn04r-ciscoPacketTracer7-7.3.1.drv' failed to build
error: builder for '/nix/store/xqqvahkxwjx1iah5q5lb2mfd227cbf05-upwork_5.8.0.24_amd64.deb.drv' failed with exit code 1;
       last 11 log lines:
       >
       > ***
       > Unfortunately, we cannot download file upwork_5.8.0.24_amd64.deb automatically.
       > Please go to https://www.upwork.com/ab/downloads/os/linux/ to download it yourself, and add it to the Nix store
       > using either
       >   nix-store --add-fixed sha256 upwork_5.8.0.24_amd64.deb
       > or
       >   nix-prefetch-url --type sha256 file:///path/to/upwork_5.8.0.24_amd64.deb
       >
       > ***
       >
       For full logs, run 'nix log /nix/store/xqqvahkxwjx1iah5q5lb2mfd227cbf05-upwork_5.8.0.24_amd64.deb.drv'.
error: 1 dependencies of derivation '/nix/store/113rqmd10yjpcdi1kj8prf9gax9xad3q-upwork-5.8.0.24.drv' failed to build
error: 8 dependencies of derivation '/nix/store/ccbsh7vj108s00r6yzc45jmlz4q56lpn-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/284q42xkjys819390kwf5d9318xwa6ms-review-shell.drv' failed to build
```
