From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Revert "python3: splice python within python3Packages.callPackage""
Date: Sat, 05 Aug 2023 05:16:40 +0000
Message-ID: <247245.c1666394307@nixpkgs.nixlore.dev>
In-Reply-To: <247245@nixpkgs.nixlore.dev>
References: <247245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247245#issuecomment-1666394307
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix-diff $(nix eval --raw ".?ref=staging#pkgsCross.aarch64-multiplatform.python3Packages.cryptography.drvPath") $(nix eval --raw ".#pkgsCross.aarch64-multiplatform.python3Packages.cryptography.drvPath")` looks completely fine

What do you mean by "completely fine"?  I still see the same diff that I posted here:

https://github.com/NixOS/nixpkgs/pull/245475#issuecomment-1654940877

I'm rebuilding to see if something somewhere else got fixed.  If so I'll bisect to find out exactly what.
