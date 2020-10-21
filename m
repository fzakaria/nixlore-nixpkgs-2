From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.46.0 -> 1.47.0
Date: Wed, 21 Oct 2020 09:44:21 +0000
Message-ID: <100038.c713447044@nixpkgs.nixlore.dev>
In-Reply-To: <100038@nixpkgs.nixlore.dev>
References: <100038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100038#issuecomment-713447044
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't have a MacOS to build rustc, so I can only test it under NixOS

- 1.46 apparently wouldn't build on darwin: https://hydra.nixos.org/build/128509615
- 1.47 probably still hasn't been attempted by Hydra: https://hydra.nixos.org/build/128809173 (I bumped it now so that we might know soon.)

Note that `rustc.x86_64-darwin` is a blocker for the `nixpkgs-unstable` channel (though I do consider it less important than most of other channels).
