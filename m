From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] lisp-modules: replace with an implementation based on github:uthar/nix-cl
Date: Wed, 05 Apr 2023 12:40:01 +0000
Message-ID: <218870.c1497420989@nixpkgs.nixlore.dev>
In-Reply-To: <218870@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870#issuecomment-1497420989
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe it is a good question if we want to set hydraPlatforms to [] outside a known-used set

Sounds good, I can take this task. I'll create a patch that sets an empty `hydraPlatforms` based on an allow-list of packages, starting from what was available in `lispPackages`

Should we also remove `recurseIntoAttrs` from `lispPackages` and `lispPackages_new`, now that `sbclPackages` is the preferred option?

I also noticed that `clasp-common-lisp` [won't build on arm](https://hydra.nixos.org/build/214768828/log). How to disable it, so that it runs only on x86_64 ?

> could I invite you to create a NixOS team @NixOS/lisp

Sounds good, created the org and added @lukego @7c6f434c (Hope that's fine with you).
