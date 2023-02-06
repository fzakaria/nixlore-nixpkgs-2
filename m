From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] wayland-scanner: split from wayland
Date: Mon, 06 Feb 2023 10:30:42 +0000
Message-ID: <214906.c1418858249@nixpkgs.nixlore.dev>
In-Reply-To: <214906@nixpkgs.nixlore.dev>
References: <214906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214906#issuecomment-1418858249
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The remaining occurrences of `wayland.withLibraries` are in

- pkgs/development/libraries/wayland/protocols.nix
- pkgs/tools/graphics/mesa-demos/default.nix (well...)

and also `wayland.bin` in

- pkgs/applications/networking/browsers/chromium/common.nix
