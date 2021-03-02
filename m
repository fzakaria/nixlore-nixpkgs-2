From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apostrophe: 2.2.0.3 -> 2.3
Date: Tue, 02 Mar 2021 13:13:48 +0000
Message-ID: <114834.c788899550@nixpkgs.nixlore.dev>
In-Reply-To: <114834@nixpkgs.nixlore.dev>
References: <114834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114834#issuecomment-788899550
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114834` at e8a15480 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- apostrophe <https://gist.github.com/220fc373aa4e1548d389eac3f8b0bcaf>

  2 suggestions:

- warning: meson-cmake <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/meson-cmake.md>

Meson uses CMake as a fallback dependency resolution method and it likely is not necessary here. The message about cmake not being found is purely informational.

Near pkgs/applications/editors/apostrophe/default.nix:26:3:
```
   |
26 |   nativeBuildInputs = [ meson ninja cmake pkg-config desktop-file-utils
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/editors/apostrophe/default.nix:52:5:
```
   |
52 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 114834` at e8a15480 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- apostrophe <https://gist.github.com/ca373fe521d9435db216c949795bee93>

  2 suggestions:

- warning: meson-cmake <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/meson-cmake.md>

Meson uses CMake as a fallback dependency resolution method and it likely is not necessary here. The message about cmake not being found is purely informational.

Near pkgs/applications/editors/apostrophe/default.nix:26:3:
```
   |
26 |   nativeBuildInputs = [ meson ninja cmake pkg-config desktop-file-utils
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/editors/apostrophe/default.nix:52:5:
```
   |
52 |     license = licenses.gpl3;
   |     ^
```
