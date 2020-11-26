From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpdf: 10.0.3 -> 10.0.4
Date: Thu, 26 Nov 2020 18:55:43 +0000
Message-ID: <105057.c734443337@nixpkgs.nixlore.dev>
In-Reply-To: <105057@nixpkgs.nixlore.dev>
References: <105057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105057#issuecomment-734443337
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/teto/.cache/nixpkgs-review/pr-105057/build.nix
warning: unknown setting 'experimental-features'
[14 built, 164 copied (2156.3 MiB), 698.8 MiB DL]
https://github.com/NixOS/nixpkgs/pull/105057
10 packages built:
cups-filters img2pdf ocrmypdf pdfarranger python37Packages.img2pdf python37Packages.pikepdf python38Packages.pikepdf qpdf splix system-config-printer

```
