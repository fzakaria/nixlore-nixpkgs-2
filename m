From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libopenmpt: 0.6.6 -> 0.6.8
Date: Sat, 11 Feb 2023 11:44:19 +0000
Message-ID: <209848.r1294511435@nixpkgs.nixlore.dev>
In-Reply-To: <209848@nixpkgs.nixlore.dev>
References: <209848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209848#pullrequestreview-1294511435
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Rebuild amount too large to fully `nixpkgs-review`.

I (x86_64-{linux,darwin}, where available)
- Built `libopenmpt`, `libopenmpt-modplug`, `srb2`, `audacious`, `ffmpeg-full`
- Played a ProTracker module in `libopenmpt`, `audacious`, `ffmpeg-full`
- Played a level in `srb2`

Bump LGTM.

---

Stable & unstable channels are on the same minor version, upstream does (something close enough to) semver, changelogs don't indicate any breaking API changes.

> **libopenmpt 0.6.7 (2023-01-08)**
> 
>     [Bug] openmpt123: openmpt123 crashed on Windows 9x when showing any console output.
>     IT: In sample mode, portamento to a different sample turns off the filter if cutoff / resonance was previously 127 / 0.
>     S3M Detect files saved with Graoumf Tracker instead of claiming they were made with OpenMPT 4.47.
> 
>     S3M: Pattern loop state was not propagated anymore since libopenmpt 0.6.0, leading to wrong song length calculation and SB0 + SBx being located on different channels not working properly anymore.

> **libopenmpt 0.6.8 (2023-01-29)**
> 
>     [Bug] DSYM: Loading DSYM files got broken in 0.6.7.
>     When seeking around in a module, the tempo was sometimes incorrectly limited to 255 BPM.
> 
>     Initial instrument cutoff was broken for OPL instruments in libopenmnpt 0.6.7.

Marking for backport to stable.

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
