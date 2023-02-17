From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-fonts: split into 1618 packages
Date: Fri, 17 Feb 2023 15:27:27 +0000
Message-ID: <215335.c1434805112@nixpkgs.nixlore.dev>
In-Reply-To: <215335@nixpkgs.nixlore.dev>
References: <215335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215335#issuecomment-1434805112
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no package needs all the fonts

so we could remove 99% and add a `add-font-family.sh` script (similar to `update.sh`)
which would fetch checksums of TTF files, and add the font to `srcs.nix`

fetching TTF files is more efficient than sparse checkout
