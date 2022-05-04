From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Wed, 04 May 2022 13:26:39 +0000
Message-ID: <119942.c1117313020@nixpkgs.nixlore.dev>
In-Reply-To: <119942@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#issuecomment-1117313020
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> First of all thanks for opening the door to make overriding `src` a little bit more sane. Am I correct that the `mkDerivation` from `pkgs` (_not_ `stdenv.mkDerivation`), does not yet work as in this pr?

there is no `mkDerivation` in `pkgs`

basically everything uses make-derivation.nix in some form so this should work everywhere
