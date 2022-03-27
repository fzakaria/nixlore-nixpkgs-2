From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.x86_64-darwin.hello fails with infinite recursion at stdenv/generic/make-derivation.nix
Date: Sun, 27 Mar 2022 16:04:41 +0000
Message-ID: <165804.c1079960950@nixpkgs.nixlore.dev>
In-Reply-To: <165804@nixpkgs.nixlore.dev>
References: <165804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165804#issuecomment-1079960950
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC cross compiling to x86_64-darwin was never supported anyways. The only darwin cross target that works is `aarch64-darwin`, but only from `x86_64-darwin`.
