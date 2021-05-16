From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] TEST: reformat all nix files with nixpkgs-fmt
Date: Sun, 16 May 2021 20:53:30 +0000
Message-ID: <121490.c841876128@nixpkgs.nixlore.dev>
In-Reply-To: <121490@nixpkgs.nixlore.dev>
References: <121490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121490#issuecomment-841876128
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AFAICS also automagically created files are touched. Shouldn't we exclude these? (or fix the upstream tools)

One auto-generated file looks like it is responsible for the majority of the diff in this PR.

```
 pkgs/development/haskell-modules/hackage-packages.nix
 1 file changed, 505371 insertions(+), 249022 deletions(-)
```
