From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zettlr: 2.3.0 -> 3.0.2
Date: Sun, 22 Oct 2023 21:55:25 +0000
Message-ID: <253676.r1691495764@nixpkgs.nixlore.dev>
In-Reply-To: <253676@nixpkgs.nixlore.dev>
References: <253676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253676#pullrequestreview-1691495764
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`nixpkgs-review` is failing for me, since `all-packages.nix` uses [a reference to `zettlr-beta`](https://github.com/NixOS/nixpkgs/blob/de59540c5628c678ebf5c30e3c465e11c2b90bba/pkgs/top-level/all-packages.nix#L42096). Please drop it there, too
