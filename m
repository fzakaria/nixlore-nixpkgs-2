From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtool: fix /usr/bin/file impurity affecting cross-compilation
Date: Fri, 01 Apr 2022 21:55:33 +0000
Message-ID: <166722.c1086361350@nixpkgs.nixlore.dev>
In-Reply-To: <166722@nixpkgs.nixlore.dev>
References: <166722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166722#issuecomment-1086361350
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried adding it to `pkgs/stdenv/cross/default.nix` ... but this didn't seem to work.

Okay, I figured out how to make this work.  See https://github.com/NixOS/nixpkgs/pull/166879.

I prefer #166879 one over this PR, but I need to finish testing it first, and even if it works it probably needs to wait until the 22.05 branch-off (did that happen already?) and then go into staging since it messes around with the internals of stdenv.  I don't want to be the guy who broke the builds a month before a release.
