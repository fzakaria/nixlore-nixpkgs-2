From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dino fails to build on aarch64-darwin
Date: Wed, 01 Feb 2023 01:04:10 +0000
Message-ID: <213828.c1411292128@nixpkgs.nixlore.dev>
In-Reply-To: <213828@nixpkgs.nixlore.dev>
References: <213828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213828#issuecomment-1411292128
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A dirty hack:

```
  NIX_LDFLAGS = lib.optionalString stdenv.isDarwin "-lgpg-error";
```
