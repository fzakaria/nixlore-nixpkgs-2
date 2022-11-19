From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix splicing in overrideAttrs
Date: Sat, 19 Nov 2022 10:43:26 +0000
Message-ID: <201734.c1320857056@nixpkgs.nixlore.dev>
In-Reply-To: <201734@nixpkgs.nixlore.dev>
References: <201734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201734#issuecomment-1320857056
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed a fix.

```
nix-repl> toString pkgsCross.aarch64-multiplatform.__splicedPackages.zlib.dev  
"/nix/store/rdn3ky83pa8xz9prqip7mkw7618jjcv3-zlib-aarch64-unknown-linux-gnu-1.2.13-dev
```

The TODOs in it are out of scope for this PR.
