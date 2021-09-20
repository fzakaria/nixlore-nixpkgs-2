From: "nixbitcoin" <nixbitcoin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrs: 0.8.10 -> 0.8.11
Date: Mon, 20 Sep 2021 15:15:30 +0000
Message-ID: <137647.c923022286@nixpkgs.nixlore.dev>
In-Reply-To: <137647@nixpkgs.nixlore.dev>
References: <137647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137647#issuecomment-923022286
X-GitHub-Login: nixbitcoin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue was that I was building with `nix-build -E 'with import <nixpkgs> {}; callPackage ./default.nix {}'` and `<nixpkgs>` was referring to a different nixpkgs version.
