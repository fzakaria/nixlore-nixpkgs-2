From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codesign_allocate: use absolute path
Date: Sun, 18 Jun 2023 12:47:51 +0000
Message-ID: <238323.c1596132555@nixpkgs.nixlore.dev>
In-Reply-To: <238323@nixpkgs.nixlore.dev>
References: <238323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238323#issuecomment-1596132555
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Took a few hours, but I can confirm these two build now:

```
# freetype from aarch64-darwin to aarch64-linux
nix build .#legacyPackages.aarch64-darwin.pkgsCross.aarch64-multiplatform.freetype

# hello from x86_64-darwin to aarch64-darwin
nix build .#legacyPackages.x86_64-darwin.pkgsCross.aarch64-darwin.hello
```
