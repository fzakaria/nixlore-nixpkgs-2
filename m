From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: fix c++ headers when same triplet cross compiling
Date: Thu, 29 Jun 2023 00:36:13 +0000
Message-ID: <240435.c1612275495@nixpkgs.nixlore.dev>
In-Reply-To: <240435@nixpkgs.nixlore.dev>
References: <240435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240435#issuecomment-1612275495
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been testing with `pkgsCross.gnu64-portable.nix`, where `gnu64-portable` is `gnu64 // { xcodePlatform = "hello"; }`, the attribute is there to make sure nixpkgs treats it as cross compilation. Note sure if `gnu64` alone is always considered cross.
