From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust: fix compiler flags when used outside nix shell
Date: Mon, 14 Jun 2021 05:28:56 +0000
Message-ID: <126808.c860375319@nixpkgs.nixlore.dev>
In-Reply-To: <126808@nixpkgs.nixlore.dev>
References: <126808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126808#issuecomment-860375319
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126808` at ceed1e28 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages built successfully:

- faust2alqt
- faust2alsa
- faust2csound
- faust2jack
- faust2jackrust
- faust2jaqt
- faust2ladspa
- faust2lv2
- faustPhysicalModeling
- faustStk

--------

Result of `nixpkgs-review pr 126808` at ceed1e28 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- magnetophonDSP.VoiceOfFaust

  21 packages built successfully:

- faust2alqt
- faust2alsa
- faust2csound
- faust2jack
- faust2jackrust
- faust2jaqt
- faust2ladspa
- faust2lv2
- faustPhysicalModeling
- faustStk
- magnetophonDSP.CharacterCompressor
- magnetophonDSP.CompBus
- magnetophonDSP.ConstantDetuneChorus
- magnetophonDSP.LazyLimiter
- magnetophonDSP.MBdistortion
- magnetophonDSP.RhythmDelay
- magnetophonDSP.faustCompressors
- magnetophonDSP.pluginUtils
- magnetophonDSP.shelfMultiBand
- mooSpace
- tambura

  12 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern ' error ' doesn't match anything in file '/nix/store/az3vn2d1vwmc23kmdwpzxrkvrzh5d806-faust2jaqt-2.30.5/bin/faust2jackserver'
Near pkgs/applications/audio/faust/faust2.nix:143:0:
```
    |
143 |         description = "The ${baseName} script, part of faust functional programming language for realtime audio signal processing";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern ' error ' doesn't match anything in file '/nix/store/az3vn2d1vwmc23kmdwpzxrkvrzh5d806-faust2jaqt-2.30.5/bin/faust2jaqt'
Near pkgs/applications/audio/faust/faust2.nix:143:0:
```
    |
143 |         description = "The ${baseName} script, part of faust functional programming language for realtime audio signal processing";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern ' error ' doesn't match anything in file '/nix/store/zi90nhd2g8bpdban4d59n8yq5kwhizw2-faust2ladspa-2.30.5/bin/faust2ladspa'
Near pkgs/applications/audio/faust/faust2.nix:143:0:
```
    |
143 |         description = "The ${baseName} script, part of faust functional programming language for realtime audio signal processing";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern ' error ' doesn't match anything in file '/nix/store/cv22gvs8z48vxfvvkn5vnnfcgxm554gf-faust2csound-2.30.5/bin/faust2csound'
Near pkgs/applications/audio/faust/faust2.nix:143:0:
```
    |
143 |         description = "The ${baseName} script, part of faust functional programming language for realtime audio signal processing";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern ' error ' doesn't match anything in file '/nix/store/r61f0alpywlfzni5hp459w1fcplnmfbs-faust2alqt-2.30.5/bin/faust2alqt'
Near pkgs/applications/audio/faust/faust2.nix:143:0:
```
    |
143 |         description = "The ${baseName} script, part of faust functional programming language for realtime audio signal processing";
    | ^
```
- warning: unused-argument

Unused argument: `baseName`.
Near pkgs/applications/audio/faust/faust2.nix:164:7:
```
    |
164 |     { baseName
    |       ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern ' error ' doesn't match anything in file '/nix/store/s6ykg5lxmq45d4xgk5p7crbld4647ghp-faust2jack-2.30.5/bin/faust2jack'
Near pkgs/applications/audio/faust/faust2.nix:143:0:
```
    |
143 |         description = "The ${baseName} script, part of faust functional programming language for realtime audio signal processing";
    | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/faust/faust2.nix:36:5:
```
   |
36 |     license = licenses.gpl2;
   |     ^
```
- warning: unused-argument

Unused argument: `baseName`.
Near pkgs/applications/audio/faust/faust2.nix:208:7:
```
    |
208 |     { baseName
    |       ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern ' error ' doesn't match anything in file '/nix/store/8mjnmcc4l2d30xsb332gp403nynfq0m4-faust2alsa-2.30.5/bin/faust2alsa'
Near pkgs/applications/audio/faust/faust2.nix:143:0:
```
    |
143 |         description = "The ${baseName} script, part of faust functional programming language for realtime audio signal processing";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern ' error ' doesn't match anything in file '/nix/store/s6ykg5lxmq45d4xgk5p7crbld4647ghp-faust2jack-2.30.5/bin/faust2jackconsole'
Near pkgs/applications/audio/faust/faust2.nix:143:0:
```
    |
143 |         description = "The ${baseName} script, part of faust functional programming language for realtime audio signal processing";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern ' error ' doesn't match anything in file '/nix/store/xy8yliyhpp28dsdbhp0mfy9sn10h1bw3-faust2jackrust-2.30.5/bin/faust2jackrust'
Near pkgs/applications/audio/faust/faust2.nix:143:0:
```
    |
143 |         description = "The ${baseName} script, part of faust functional programming language for realtime audio signal processing";
    | ^
```
