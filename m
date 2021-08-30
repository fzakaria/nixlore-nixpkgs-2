From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalonetray: 0.8.3 -> 0.8.4
Date: Mon, 30 Aug 2021 20:58:52 +0000
Message-ID: <136188.c908689831@nixpkgs.nixlore.dev>
In-Reply-To: <136188@nixpkgs.nixlore.dev>
References: <136188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136188#issuecomment-908689831
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136188` at 11345ae6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- stalonetray

  3 suggestions:

- warning: unused-argument

Unused argument: `fetchurl`.
Near pkgs/applications/window-managers/stalonetray/default.nix:6:3:
```
  |
6 | , fetchurl
  |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/window-managers/stalonetray/default.nix:59:5:
```
   |
59 |     license = licenses.gpl2;
   |     ^
```
- warning: unused-argument

Unused argument: `xorgproto`.
Near pkgs/applications/window-managers/stalonetray/default.nix:12:3:
```
   |
12 | , xorgproto
   |   ^
```
--------

Result of `nixpkgs-review pr 136188` at c2f8476d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- stalonetray
