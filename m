From: "r1w1s1" <r1w1s1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: fix nixos-rebuild-target-host
Date: Sat, 12 Dec 2026 20:18:59 +0000
Message-ID: <601330.c7659120577@nixpkgs.nixlore.dev>
In-Reply-To: <601330@nixpkgs.nixlore.dev>
References: <601330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601330#issuecomment-7659120577
X-GitHub-Login: r1w1s1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested commit 2dd1c0843b47 locally with:

`nix-build -A nixosTests.nixos-rebuild-target-host`

The VM test passed.
