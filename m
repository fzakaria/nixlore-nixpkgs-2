From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediastreamer: 4.4.32 -> 4.4.33
Date: Sun, 14 Mar 2021 14:21:12 +0000
Message-ID: <116316.c798916120@nixpkgs.nixlore.dev>
In-Reply-To: <116316@nixpkgs.nixlore.dev>
References: <116316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116316#issuecomment-798916120
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116316` at 7f5fa451 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- liblinphone
- linphone

  3 packages built successfully:

- mediastreamer <https://gist.github.com/de010322efbac78d71c0aab81a9411f1>
- mediastreamer-openh264 <https://gist.github.com/ca6025bd0d0e42993414b1fe21babc59>
- msilbc <https://gist.github.com/45effd7740cd8d0b6b7a70e2c392a93d>

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/mediastreamer/default.nix:105:5:
```
    |
105 |     license = licenses.gpl3;
    |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/mediastreamer/default.nix:7:3:
```
  |
7 | , fetchpatch
  |   ^
```
