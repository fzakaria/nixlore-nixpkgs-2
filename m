From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] solaar: 1.0.2 -> 1.0.5
Date: Mon, 10 May 2021 08:35:26 +0000
Message-ID: <122424.c836368713@nixpkgs.nixlore.dev>
In-Reply-To: <122424@nixpkgs.nixlore.dev>
References: <122424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122424#issuecomment-836368713
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122424` at 1ba244d3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- logitech-udev-rules
- ltunify
- solaar

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/logitech-udev-rules/default.nix:16:26:
```
   |
16 |     inherit (solaar.meta) homepage license platforms;
   |                          ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/applications/misc/solaar/default.nix:40:0:
```
   |
40 |     description = "Linux devices manager for the Logitech Unifying Receiver";
   | ^
```
--------

Result of `nixpkgs-review pr 122424` at 1ba244d3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- logitech-udev-rules
- ltunify
- solaar

  2 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/applications/misc/solaar/default.nix:40:0:
```
   |
40 |     description = "Linux devices manager for the Logitech Unifying Receiver";
   | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/logitech-udev-rules/default.nix:16:26:
```
   |
16 |     inherit (solaar.meta) homepage license platforms;
   |                          ^
```
