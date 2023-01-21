From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] kodi: 19.4 -> 20.0
Date: Sat, 21 Jan 2023 22:32:56 +0000
Message-ID: <201835.c1399345550@nixpkgs.nixlore.dev>
In-Reply-To: <201835@nixpkgs.nixlore.dev>
References: <201835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201835#issuecomment-1399345550
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am testing with the following config (to include specifically everything that was changed in this PR):

```
    (pkgs.kodi.passthru.withPackages (kodiPkgs: with kodiPkgs; [
      # test
      arrow arteplussept certifi chardet dateutil defusedxml future idna
      inputstream-adaptive inputstream-ffmpegdirect inputstream-rtmp
      inputstreamhelper invidious joystick keymap six
      libretro-genplus libretro-mgba libretro-snes9x
      libretro myconnpy pvr-hdhomerun pvr-hts pvr-iptvsimple requests-cache
      requests routing signals simplejson six steam-controller trakt-module
      trakt typing_extensions urllib3 vfs-libarchive vfs-sftp
      visualization-waveform websocket youtube
    ]))
```
I will post the issues I encounter
