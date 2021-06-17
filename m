From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thinkfan: 1.2.1 -> 1.2.2
Date: Thu, 17 Jun 2021 13:28:19 +0000
Message-ID: <127210.c863239477@nixpkgs.nixlore.dev>
In-Reply-To: <127210@nixpkgs.nixlore.dev>
References: <127210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127210#issuecomment-863239477
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127210` at 0cdc3ca9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- nixos-install-tools
- thinkfan

--------

Result of `nixpkgs-review pr 127210` at 0cdc3ca9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- nixos-install-tools
- thinkfan

  8 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/kill' doesn't match anything in file 'rcscripts/systemd/override.conf'
Near pkgs/tools/system/thinkfan/default.nix:48:0:
```
   |
48 |     description = "A simple, lightweight fan control program";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/kill' doesn't match anything in file 'rcscripts/systemd/thinkfan-sleep.service'
Near pkgs/tools/system/thinkfan/default.nix:48:0:
```
   |
48 |     description = "A simple, lightweight fan control program";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/sleep' doesn't match anything in file 'rcscripts/systemd/thinkfan.service.cmake'
Near pkgs/tools/system/thinkfan/default.nix:48:0:
```
   |
48 |     description = "A simple, lightweight fan control program";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/kill' doesn't match anything in file 'rcscripts/systemd/thinkfan-wakeup.service'
Near pkgs/tools/system/thinkfan/default.nix:48:0:
```
   |
48 |     description = "A simple, lightweight fan control program";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/pkill' doesn't match anything in file 'rcscripts/systemd/override.conf'
Near pkgs/tools/system/thinkfan/default.nix:48:0:
```
   |
48 |     description = "A simple, lightweight fan control program";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/sleep' doesn't match anything in file 'rcscripts/systemd/thinkfan-wakeup.service'
Near pkgs/tools/system/thinkfan/default.nix:48:0:
```
   |
48 |     description = "A simple, lightweight fan control program";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/pkill' doesn't match anything in file 'rcscripts/systemd/thinkfan.service.cmake'
Near pkgs/tools/system/thinkfan/default.nix:48:0:
```
   |
48 |     description = "A simple, lightweight fan control program";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/sleep' doesn't match anything in file 'rcscripts/systemd/override.conf'
Near pkgs/tools/system/thinkfan/default.nix:48:0:
```
   |
48 |     description = "A simple, lightweight fan control program";
   | ^
```
