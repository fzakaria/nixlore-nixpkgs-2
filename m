From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] faust2: unstable-2020-08-27 -> 2.30.5, faustlive: unstable-dev-2020-08-03 -> 2.5.5
Date: Sat, 22 May 2021 22:11:47 +0000
Message-ID: <124063.c846469793@nixpkgs.nixlore.dev>
In-Reply-To: <124063@nixpkgs.nixlore.dev>
References: <124063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124063#issuecomment-846469793
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124063` at 2246dc43 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- foo-yc20
- purePackages.faust

  1 package failed to build:

- kapitonov-plugins-pack <https://gist.github.com/b46c901b29c0acd9003fbfe2006227d4>

  10 packages built successfully:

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

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 124063` at 2246dc43 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- foo-yc20
- purePackages.faust

  1 package skipped due to time constraints:

- magnetophonDSP.VoiceOfFaust

  23 packages built successfully:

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
- faustlive
- kapitonov-plugins-pack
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

  18 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern ' error ' doesn't match anything in file '/nix/store/nmklfm7k4qdz2hglais1z75m1pzv48py-faust2jaqt-2.30.5/bin/faust2jackserver'
Near pkgs/applications/audio/faust/faust2.nix:144:0:
```
    |
144 |         description = "The ${baseName} script, part of faust functional programming language for realtime audio signal processing";
    | ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

bc is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/audio/faust/faustlive.nix:19:3:
```
   |
19 |   buildInputs = [
   |   ^
```
- warning: unused-argument

Unused argument: `baseName`.
Near pkgs/applications/audio/faust/faust2.nix:165:7:
```
    |
165 |     { baseName
    |       ^
```
- warning: unused-argument

Unused argument: `baseName`.
Near pkgs/applications/audio/faust/faust2.nix:201:7:
```
    |
201 |     { baseName
    |       ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

which is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/audio/faust/faustlive.nix:19:3:
```
   |
19 |   buildInputs = [
   |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern ' error ' doesn't match anything in file '/nix/store/qvviiajapd93arcrlbrxspwy8jhsad3h-faust2ladspa-2.30.5/bin/faust2ladspa'
Near pkgs/applications/audio/faust/faust2.nix:144:0:
```
    |
144 |         description = "The ${baseName} script, part of faust functional programming language for realtime audio signal processing";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern ' error ' doesn't match anything in file '/nix/store/nmklfm7k4qdz2hglais1z75m1pzv48py-faust2jaqt-2.30.5/bin/faust2jaqt'
Near pkgs/applications/audio/faust/faust2.nix:144:0:
```
    |
144 |         description = "The ${baseName} script, part of faust functional programming language for realtime audio signal processing";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern ' error ' doesn't match anything in file '/nix/store/lbvfpz8v97v2lfx4gzi8p5i7sskjyr6g-faust2alsa-2.30.5/bin/faust2alsa'
Near pkgs/applications/audio/faust/faust2.nix:144:0:
```
    |
144 |         description = "The ${baseName} script, part of faust functional programming language for realtime audio signal processing";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern ' error ' doesn't match anything in file '/nix/store/mpdlfph93ka58366lnik6vm6lsbdskqx-faust2jackrust-2.30.5/bin/faust2jackrust'
Near pkgs/applications/audio/faust/faust2.nix:144:0:
```
    |
144 |         description = "The ${baseName} script, part of faust functional programming language for realtime audio signal processing";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern ' error ' doesn't match anything in file '/nix/store/iwfdwj77drrx9rwygd6ksxyyd9plnqd9-faust2jack-2.30.5/bin/faust2jackconsole'
Near pkgs/applications/audio/faust/faust2.nix:144:0:
```
    |
144 |         description = "The ${baseName} script, part of faust functional programming language for realtime audio signal processing";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern ' error ' doesn't match anything in file '/nix/store/kiw2l0b4yw5v2afnhh98fga1gjb2w6l9-faust2firefox-2.30.5/bin/faust2firefox'
Near pkgs/applications/audio/faust/faust2.nix:144:0:
```
    |
144 |         description = "The ${baseName} script, part of faust functional programming language for realtime audio signal processing";
    | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/faust/faustlive.nix:43:5:
```
   |
43 |     license = licenses.gpl3;
   |     ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern ' error ' doesn't match anything in file '/nix/store/bds6z248vqs91dksjfz4qi45xisxs11b-faust2alqt-2.30.5/bin/faust2alqt'
Near pkgs/applications/audio/faust/faust2.nix:144:0:
```
    |
144 |         description = "The ${baseName} script, part of faust functional programming language for realtime audio signal processing";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern ' error ' doesn't match anything in file '/nix/store/dkflz6ldwrsqd7v0jf7v111z6hj4ms4c-faust2csound-2.30.5/bin/faust2csound'
Near pkgs/applications/audio/faust/faust2.nix:144:0:
```
    |
144 |         description = "The ${baseName} script, part of faust functional programming language for realtime audio signal processing";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern ' error ' doesn't match anything in file '/nix/store/iwfdwj77drrx9rwygd6ksxyyd9plnqd9-faust2jack-2.30.5/bin/faust2jack'
Near pkgs/applications/audio/faust/faust2.nix:144:0:
```
    |
144 |         description = "The ${baseName} script, part of faust functional programming language for realtime audio signal processing";
    | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/faust/faust2.nix:37:5:
```
   |
37 |     license = licenses.gpl2;
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/audio/faust/faustlive.nix:28:3:
```
   |
28 |   installPhase = ''
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/audio/faust/faustlive.nix:35:3:
```
   |
35 |   meta = with lib; {
   |   ^
```
