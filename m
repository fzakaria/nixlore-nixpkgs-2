From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] lisp-modules: replace with an implementation based on github:uthar/nix-cl
Date: Wed, 05 Apr 2023 12:54:03 +0000
Message-ID: <218870.c1497438142@nixpkgs.nixlore.dev>
In-Reply-To: <218870@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870#issuecomment-1497438142
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also noticed that `clasp-common-lisp` [won't build on arm](https://hydra.nixos.org/build/214768828/log). How to disable it, so that it runs only on x86_64 ?

Ensure correct `meta.platforms` or `meta.broken`, ideally.
