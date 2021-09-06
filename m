From: "danielphan2003" <danielphan2003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotify-unwrapped: 1.1.55.498.gf9a83c60 -> 1.1.67.586.gbb5ef64e
Date: Mon, 06 Sep 2021 02:47:19 +0000
Message-ID: <136374.c913297269@nixpkgs.nixlore.dev>
In-Reply-To: <136374@nixpkgs.nixlore.dev>
References: <136374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136374#issuecomment-913297269
X-GitHub-Login: danielphan2003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This build requires adding `xorg.libxshmfence` to its [`deps`][deps], and overriding `curl` with `{ gnutlsSupport = true; sslSupport = false; }` for it to launch.

[deps]: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/audio/spotify/default.nix#L22
