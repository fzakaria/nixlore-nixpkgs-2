From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-systemmonitor: init at 5.21.1
Date: Sun, 21 Mar 2021 07:05:57 +0000
Message-ID: <117104.c803523582@nixpkgs.nixlore.dev>
In-Reply-To: <117104@nixpkgs.nixlore.dev>
References: <117104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117104#issuecomment-803523582
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117104` at ad51ca76 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- libsForQt512.plasma-systemmonitor
- libsForQt514.plasma-systemmonitor

  1 package built successfully:

- libsForQt5.plasma-systemmonitor <https://gist.github.com/b837c43595cc818e00ace6aa60061786> (libsForQt515.plasma-systemmonitor ,plasma5Packages.plasma-systemmonitor)

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/desktops/plasma-5/default.nix:85:15:
```
   |
85 |               license = with lib.licenses; [
   |               ^
```
--------

Result of `nixpkgs-review pr 117104` at ad51ca76 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- libsForQt512.plasma-systemmonitor
- libsForQt514.plasma-systemmonitor

  1 package built successfully:

- libsForQt5.plasma-systemmonitor <https://gist.github.com/1c552250e5d4683a032c15092b2aa403> (libsForQt515.plasma-systemmonitor ,plasma5Packages.plasma-systemmonitor)

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`fdl12` is a deprecated license, check if project uses `fdl12Plus` or `fdl12Only` and change `meta.license` accordingly.

Near pkgs/desktops/plasma-5/default.nix:85:15:
```
   |
85 |               license = with lib.licenses; [
   |               ^
```
