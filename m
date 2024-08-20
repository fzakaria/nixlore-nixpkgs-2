From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] wayland-scanner: split from wayland
Date: Tue, 20 Aug 2024 10:31:22 +0000
Message-ID: <214906.c2298526159@nixpkgs.nixlore.dev>
In-Reply-To: <214906@nixpkgs.nixlore.dev>
References: <214906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214906#issuecomment-2298526159
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> wine's generic nix code is a bit unusual in how it pulls in `pkgs` due to multi-abi support. Bringing `wayland-scanner` the same way it used to be exposed sounds simplest just to make it work again.

Fair enough, cleaning this up can be a separate PR, that PR is not making it more messy than it was before.
