From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: Fix overriding + `overrideAttrs`
Date: Thu, 19 Aug 2021 01:48:33 +0000
Message-ID: <134463.c901545308@nixpkgs.nixlore.dev>
In-Reply-To: <134463@nixpkgs.nixlore.dev>
References: <134463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134463#issuecomment-901545308
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this somehow removed `pkgsStatic.stdenv.__bootPackages`:

```
> nix-build . -A pkgsStatic.stdenv.__bootPackages 
error: attribute '__bootPackages' in selection path 'pkgsStatic.stdenv.__bootPackages' not found
```
