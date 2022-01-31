From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sharedown: 3.0.1 -> 3.1.0
Date: Mon, 31 Jan 2022 20:04:42 +0000
Message-ID: <155841.r868359667@nixpkgs.nixlore.dev>
In-Reply-To: <155841@nixpkgs.nixlore.dev>
References: <155841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155841#pullrequestreview-868359667
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

AFAICT, none of these failures are caused by this update

```
https://github.com/NixOS/nixpkgs/pull/155841

2 packages marked as broken and skipped:
foo-yc20 purePackages.faust

4 packages failed to build:
apache-airflow faustStk magnetophonDSP.ConstantDetuneChorus python310Packages.apache-airflow

47 packages built:
element-desktop element-desktop-wayland emscripten faust faust2alqt faust2alsa faust2csound faust2firefox faust2jack faust2jackrust faust2jaqt faust2ladspa faust2lv2 faustPhysicalModeling faustlive gotify-server grafana-image-renderer hedgedoc kapitonov-plugins-pack lemmy-ui magnetophonDSP.CharacterCompressor magnetophonDSP.CompBus magnetophonDSP.LazyLimiter magnetophonDSP.MBdistortion magnetophonDSP.RhythmDelay magnetophonDSP.VoiceOfFaust magnetophonDSP.faustCompressors magnetophonDSP.pluginUtils magnetophonDSP.shelfMultiBand mastodon matrix-alertmanager matrix-appservice-discord meshcentral mirakurun mooSpace plausible powerdns-admin puppeteer-cli rstudio rstudio-server rstudioServerWrapper rstudioWrapper sharedown tambura uivonim vieb yarn2nix
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
