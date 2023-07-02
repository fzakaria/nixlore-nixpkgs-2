From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix stagesNative
Date: Sun, 02 Jul 2023 08:33:28 +0000
Message-ID: <241025.c1616451434@nixpkgs.nixlore.dev>
In-Reply-To: <241025@nixpkgs.nixlore.dev>
References: <241025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241025#issuecomment-1616451434
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tested with nix-build -A nix --option sandbox false --show-trace after applying this diff:

This command does not show any recursion errors for me. Do you have local overlays that pull in unexpected dependencies?
