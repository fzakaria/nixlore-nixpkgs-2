From: "christoph-cullmann" <christoph-cullmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: enable JPEG XL
Date: Sat, 04 Feb 2023 22:04:54 +0000
Message-ID: <214615.c1416860075@nixpkgs.nixlore.dev>
In-Reply-To: <214615@nixpkgs.nixlore.dev>
References: <214615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214615#issuecomment-1416860075
X-GitHub-Login: christoph-cullmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-build -A krita

shows that the dependency is properly found.

`-- Found JPEGXL: /nix/store/r0vwbg9f0wg7xiy0ik3m0z1b0jsqm19z-libjxl-0.7.0/lib/libjxl.so (found suitable version "0.7.0", minimum required is "0.7.0") `
