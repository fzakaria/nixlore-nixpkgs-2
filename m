From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codesign_allocate: use absolute path
Date: Sat, 08 Jul 2023 13:24:05 +0000
Message-ID: <238323.c1627273980@nixpkgs.nixlore.dev>
In-Reply-To: <238323@nixpkgs.nixlore.dev>
References: <238323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238323#issuecomment-1627273980
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tjni Actually I can confirm `nix build .#legacyPackages.aarch64-darwin.pkgsCross.aarch64-multiplatform.freetype` builds, so this is ready for review.
