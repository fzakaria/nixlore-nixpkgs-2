From: "ryze312" <ryze312@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: packaging request: AudioRelay
Date: Thu, 03 Oct 2024 19:25:08 +0000
Message-ID: <189814.c2392165983@nixpkgs.nixlore.dev>
In-Reply-To: <189814@nixpkgs.nixlore.dev>
References: <189814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189814#issuecomment-2392165983
X-GitHub-Login: ryze312
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone needs an up to date version (0.27.5) I have packaged it in [my repository](https://code.thishorsie.rocks/ryze/stackpkgs/src/branch/main/packages/audiorelay.nix), also [on GitHub](https://github.com/ryze312/stackpkgs/blob/main/packages/audiorelay.nix).

You can use it via flake `NIXPKGS_ALLOW_UNFREE=1 nix run --impure github:ryze312/stackpkgs#audiorelay` or import an overlay and access it in your system configuration via `pkgs.stackpkgs.audiorelay`
