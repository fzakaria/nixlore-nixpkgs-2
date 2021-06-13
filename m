From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagination: init at 3.6
Date: Sun, 13 Jun 2021 07:14:41 +0000
Message-ID: <126728.c860165540@nixpkgs.nixlore.dev>
In-Reply-To: <126728@nixpkgs.nixlore.dev>
References: <126728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126728#issuecomment-860165540
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126728` at a68c9bc8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- imagination

  1 suggestion:

- warning: unused-argument

Unused argument: `gnome`.
Near pkgs/applications/video/imagination/default.nix:2:3:
```
  |
2 | , gnome, gtk3, intltool, libtool, libxslt, pkg-config, sox, wrapGAppsHook }:
  |   ^
```
