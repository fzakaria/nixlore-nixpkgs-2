From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv/make-derivation: check that all inputs are of an appropriate type
Date: Sun, 03 Apr 2022 08:51:20 +0000
Message-ID: <157106.c1086815558@nixpkgs.nixlore.dev>
In-Reply-To: <157106@nixpkgs.nixlore.dev>
References: <157106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157106#issuecomment-1086815558
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out stdenv allows nested lists for `buildInputs`, and the `nix` package relies on that...
