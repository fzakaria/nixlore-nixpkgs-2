From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] wayland-scanner: split from wayland
Date: Tue, 20 Aug 2024 09:20:48 +0000
Message-ID: <214906.c2298386291@nixpkgs.nixlore.dev>
In-Reply-To: <214906@nixpkgs.nixlore.dev>
References: <214906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214906#issuecomment-2298386291
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wine's generic nix code is a bit unusual in how it pulls in `pkgs` due to multi-abi support. Bringing `wayland-scanner` the same way it used to be exposed sounds simplest just to make it work again.
