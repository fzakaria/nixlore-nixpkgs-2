From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode, vscodium: 1.46.0 -> 1.46.1
Date: Sat, 20 Jun 2020 19:09:54 +0000
Message-ID: <91127.r434447952@nixpkgs.nixlore.dev>
In-Reply-To: <91127@nixpkgs.nixlore.dev>
References: <91127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91127#pullrequestreview-434447952
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Verified hashes.

```
❯ version="1.46.1"
❯ plat="linux-x64"
❯ archive_fmt="tar.gz"
❯ nix-prefetch-url "https://vscode-update.azurewebsites.net/${version}/${plat}/stable"
path is '/nix/store/s13ah6ni9m13fh0z2x65cpvhf2iiip7x-stable'
1c8gi2001p2f0zc165cqwwf9f8ls34fgg040qn9l08za7djb9hyv
❯ nix-prefetch-url "https://github.com/VSCodium/vscodium/releases/download/${version}/VSCodium-${plat}-${version}.${archive_fmt}"
path is '/nix/store/gfjdzw1ibyma7r8qzsyfky695ifm9p1k-VSCodium-linux-x64-1.46.1.tar.gz'
0l9sg2d0657k9dacy7k2jn8z07z50v8d1czgy4bkzbrj9vz7c6a7
❯ plat="darwin"
❯ archive_fmt="zip"
❯ nix-prefetch-url "https://vscode-update.azurewebsites.net/${version}/${plat}/stable"
path is '/nix/store/sxc5rwcyz9zmzhjjyfgkp36275mzkcbk-stable'
06n17s3qa2jkmg5qx3zvshz6rvdx33dhxn65j0x5mi62dv93gjgg
❯ nix-prefetch-url "https://github.com/VSCodium/vscodium/releases/download/${version}/VSCodium-${plat}-${version}.${archive_fmt}"
path is '/nix/store/90ibsfk29i6r5rw4lzya4rhf6s6yckl2-VSCodium-darwin-1.46.1.zip'
0mnq0ykahwfrgs28rdy1jl366qyclipsr3apnmhym1xsylk0mpfx
```

Reviewed-by: eadwu <eadwu@users.noreply.github.com>
