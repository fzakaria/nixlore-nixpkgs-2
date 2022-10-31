From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cups-pdf(-to-pdf): init
Date: Mon, 31 Oct 2022 19:08:03 +0000
Message-ID: <182360.c1297543657@nixpkgs.nixlore.dev>
In-Reply-To: <182360@nixpkgs.nixlore.dev>
References: <182360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182360#issuecomment-1297543657
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your suggestions, @SuperSandro2000 .  I applied all of them, up to changing the Imagemagick package:
We need Ghostscript support in order to rasterize the pdf file, and the "Big" variants are the only ones satisfying that (according to `all-packages.nix`).

I also rebased onto current `nixos-unstable` and resolved the conflict.  Finally, I converted the NixOS module to markdown documentation.  VM test still passes.
