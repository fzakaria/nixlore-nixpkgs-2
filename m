From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Wed, 04 May 2022 13:40:14 +0000
Message-ID: <119942.c1117327772@nixpkgs.nixlore.dev>
In-Reply-To: <119942@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#issuecomment-1117327772
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe @xaverdh is talking about https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/qt-5/mkDerivation.nix, which `pkgs.libsForQt5.callPackage` automatically injects when requested.
