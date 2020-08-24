From: "ezemtsov" <ezemtsov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] GVST: init at 0.0.1-beta
Date: Mon, 24 Aug 2020 16:28:03 +0000
Message-ID: <96190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96190
X-GitHub-Login: ezemtsov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Collection of free audio plugins

Contains the following plugins:

  Effects
  - GBand - Band-pass filter.
  - GChorus - Chorus effect.
  - GClip - Wave-shaping signal clipper.
  - GComp - Compressor.
  - GComp2 - Compressor.
  - GDelay - Delay effect.
  - GDuckDly - Ducking delay effect.
  - GFader - Signal gain (-100 to 0 dB).
  - GGain - Signal gain (-12 to 12 dB).
  - GGate - Gate.
  - GGrain - Granular resynthesis.
  - GHi - High-pass filter.
  - GLow - Low-pass filter.
  - GLFO - Triple LFO effect.
  - GMax - Limiter.
  - GMonoBass - Bass stereo imaging effect.
  - GMulti - Multi-band compressor and stereo enhancer.
  - GNormal - Noise generator for avoiding denormal problems.
  - GRevDly - Reverse delay effect.
  - GSnap - Pitch-correction.
  - GTune - Chromatic tuner.

  Instruments
  - GSinth - Mono synth using three continuous portamento sine generators.
  - GSinth2 - Extends GSinth by adding triangle, square and saw-tooth wave.

###### Motivation for this change

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/96190
base-commit: 63b8d53640ca33f8e7ffe9f20e84a9dbf9638806
