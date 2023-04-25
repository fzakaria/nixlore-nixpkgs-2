From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prefetch-npm-deps: download dev deps for git deps with install scripts
Date: Tue, 25 Apr 2023 00:26:19 +0000
Message-ID: <206476.r1398964429@nixpkgs.nixlore.dev>
In-Reply-To: <206476@nixpkgs.nixlore.dev>
References: <206476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206476#pullrequestreview-1398964429
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I did one final pass and everything looks good, with no regressions against master (4 failing builds are also all failing in Hydra)

Merging! 🎉 🚀

---

Result of `nixpkgs-review pr 206476` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- audiobookshelf (hydra failure <https://hydra.nixos.org/job/nixpkgs/trunk/audiobookshelf.x86_64-linux>)
- deltachat-desktop (hydra failure <https://hydra.nixos.org/job/nixpkgs/trunk/deltachat-desktop.x86_64-linux>)
- faustStk (hydra failure <https://hydra.nixos.org/job/nixpkgs/trunk/faustStk.x86_64-linux>)
- magnetophonDSP.ConstantDetuneChorus (hydra failure <https://hydra.nixos.org/job/nixpkgs/trunk/magnetophonDSP.ConstantDetuneChorus.x86_64-linux>)

  69 packages built:

- ansible-language-server
- authelia
- bitwarden
- cdxgen
- element-desktop
- element-desktop-wayland
- emscripten
- evcc
- faust (faust2)
- faust2alqt
- faust2alsa
- faust2csound
- faust2firefox
- faust2jack
- faust2jackrust
- faust2jaqt
- faust2ladspa
- faust2lv2
- faustPhysicalModeling
- faustlive
- guitarix
- hred
- iosevka
- iosevka-comfy.comfy
- iosevka-comfy.comfy-duo
- iosevka-comfy.comfy-fixed
- iosevka-comfy.comfy-motion
- iosevka-comfy.comfy-motion-duo
- iosevka-comfy.comfy-motion-fixed
- iosevka-comfy.comfy-wide
- iosevka-comfy.comfy-wide-duo
- iosevka-comfy.comfy-wide-fixed
- kapitonov-plugins-pack
- kaufkauflist
- lv_img_conv
- magnetophonDSP.CharacterCompressor
- magnetophonDSP.CompBus
- magnetophonDSP.LazyLimiter
- magnetophonDSP.MBdistortion
- magnetophonDSP.RhythmDelay
- magnetophonDSP.VoiceOfFaust
- magnetophonDSP.faustCompressors
- magnetophonDSP.pluginUtils
- magnetophonDSP.shelfMultiBand
- matrix-appservice-irc
- mongosh
- mooSpace
- mpvScripts.webtorrent-mpv-hook
- open-music-kontrollers.mephisto
- open-stage-control
- paperless-ngx
- photoprism
- pnpm-lock-export
- prefetch-npm-deps
- schildichat-desktop
- schildichat-desktop-wayland
- sharing
- sunshine
- tambura
- terminal-stocks
- torq
- twspace-crawler
- uptime-kuma
- vieb
- vsce
- webcord
- zigbee2mqtt
- zinc
- zrythm

Reviewed-by: lilyinstarlight <lilyinstarlight@users.noreply.github.com>
