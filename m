From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-install: add support for flakes
Date: Sat, 03 Oct 2020 17:05:47 +0000
Message-ID: <95194.c703134010@nixpkgs.nixlore.dev>
In-Reply-To: <95194@nixpkgs.nixlore.dev>
References: <95194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95194#issuecomment-703134010
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, all `nix` commands have a `--store` flag, because `--store ...` is shorthand for `--option store ...`. I'll have a PR ready shortly.

EDIT: PR opened: https://github.com/NixOS/nixpkgs/pull/99493
