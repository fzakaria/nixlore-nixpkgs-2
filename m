From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm: init at 1.1.0-alpha.8, add module
Date: Sun, 01 May 2022 14:15:33 +0000
Message-ID: <143134.c1114250445@nixpkgs.nixlore.dev>
In-Reply-To: <143134@nixpkgs.nixlore.dev>
References: <143134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143134#issuecomment-1114250445
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I copied both module and package into my local config tree, substituted `cfg.package` for `package` which references `pkgs.callPackage ./package.nix` and migrated `rustPlatform` to its nixos-unstable counterpart.

I think my mistake is using `pkgs.callPackage` instead of nixos-unstable's pkgs. (Yep, that' fixed it)
