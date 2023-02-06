From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] wayland-scanner: split from wayland
Date: Mon, 06 Feb 2023 23:06:11 +0000
Message-ID: <214906.c1419909505@nixpkgs.nixlore.dev>
In-Reply-To: <214906@nixpkgs.nixlore.dev>
References: <214906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214906#issuecomment-1419909505
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Things that still need to be checked:

- [ ] ~nix-review to catch packages that relied on wayland in `buildInputs` and `strictDeps = false` to get wayland-scanner~
- [ ] test cross compilation of all packages that directly depend on wayland-scanner (they might need pkg-config in `depsBuildBuild` now)
