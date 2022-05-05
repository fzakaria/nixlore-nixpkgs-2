From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libXdmcp-1.1.3: No such file or directory
Date: Thu, 05 May 2022 23:31:39 +0000
Message-ID: <171707.c1119137869@nixpkgs.nixlore.dev>
In-Reply-To: <171707@nixpkgs.nixlore.dev>
References: <171707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171707#issuecomment-1119137869
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ sudo nix-store --verify --check-contents --repair
reading the Nix store...
checking path existence...
path '/nix/store/49l9zvr2gzb3nnh3jh5snr5bx3wcc75m-gmp-with-cxx-6.2.1' disappeared, but it still has valid referrers!
copying path '/nix/store/49l9zvr2gzb3nnh3jh5snr5bx3wcc75m-gmp-with-cxx-6.2.1' from 'https://cache.nixos.org'...
path '/nix/store/6bypkn73z1qbvwc7c0l76gvxlgfrhqs6-libXdmcp-1.1.3' disappeared, but it still has valid referrers!
copying path '/nix/store/6bypkn73z1qbvwc7c0l76gvxlgfrhqs6-libXdmcp-1.1.3' from 'https://cache.nixos.org'...
path '/nix/store/ambcd7zgcw8g1i3kx9wrgcw4dj5jhlyz-json-c-0.15' disappeared, but it still has valid referrers!
copying path '/nix/store/ambcd7zgcw8g1i3kx9wrgcw4dj5jhlyz-json-c-0.15' from 'https://cache.nixos.org'...
path '/nix/store/disz7921j2cly1d6259g7vr9n0qf0n8a-icu4c-70.1' disappeared, but it still has valid referrers!
copying path '/nix/store/disz7921j2cly1d6259g7vr9n0qf0n8a-icu4c-70.1' from 'https://cache.nixos.org'...
```
