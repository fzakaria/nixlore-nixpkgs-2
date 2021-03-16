From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imagemagick: 7.0.10-61 -> 7.0.11-3
Date: Tue, 16 Mar 2021 20:49:17 +0000
Message-ID: <116332.c800594570@nixpkgs.nixlore.dev>
In-Reply-To: <116332@nixpkgs.nixlore.dev>
References: <116332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116332#issuecomment-800594570
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport in faf316fd5a1642e5eae70d500f06384a28bfdd6c, 9c34c8620db2bcaf591d562b1d784f610c248de8.

Tested with `nix build .#imagemagick7 .#vapoursynth .#python3Packages.Wand .#knightos-kimg`
