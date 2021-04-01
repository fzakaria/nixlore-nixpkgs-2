From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_latest: 11 -> 12
Date: Thu, 01 Apr 2021 12:46:01 +0000
Message-ID: <116646.c811882502@nixpkgs.nixlore.dev>
In-Reply-To: <116646@nixpkgs.nixlore.dev>
References: <116646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116646#issuecomment-811882502
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've already pushed RC3 in 7c27d4981556c0a0a5ca9cf0e8eeaf579538883e as some other distros already package it and we desparately need it for Chromium (M90 will be released in 12 days). Anyway, `llvmPackages_12.stdenv` seems to work (the `chromiumBeta` build failed due to an unrelated issue) but I've just noticed that at least `llvmPackages_12.libunwind` still fails.

@GrahamcOfBorg build llvmPackages_12

3
