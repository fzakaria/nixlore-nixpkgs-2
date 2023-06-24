From: "revuwa" <revuwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Avidemux startup error, missing library (libADM_coreVideoCodec6.so)
Date: Sat, 24 Jun 2023 05:35:14 +0000
Message-ID: <239424.c1605275277@nixpkgs.nixlore.dev>
In-Reply-To: <239424@nixpkgs.nixlore.dev>
References: <239424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239424#issuecomment-1605275277
X-GitHub-Login: revuwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried:
`sudo nix store repair /nix/store/4m7z30fmc4pkivr55ww84sjpqxy4gppi-avidemux-2.8.1`
to enforce rebuild the package, and after that by override an attribute inside my configuration.nix, which let avidemux recompile completely. With the same result/error.

Grateful for any hint.
