From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate use of stdenv.lib across Nixpkgs
Date: Sun, 17 Jan 2021 17:03:18 +0000
Message-ID: <108938.c761844491@nixpkgs.nixlore.dev>
In-Reply-To: <108938@nixpkgs.nixlore.dev>
References: <108938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108938#issuecomment-761844491
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pkgs/development 30640

Around 24000+ replacements out of 30k+ are concentrated in `pkgs/development/haskell-modules/hackage-packages.nix` - should be trivial to regenerate the file with the new desired contents.
