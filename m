From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add nixpkgs tooling for `pnpm-lock.yaml`
Date: Wed, 19 Jul 2023 16:12:05 +0000
Message-ID: <231513.c1642375998@nixpkgs.nixlore.dev>
In-Reply-To: <231513@nixpkgs.nixlore.dev>
References: <231513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231513#issuecomment-1642375998
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [`master`/pkgs/applications/misc/pot/default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/pot/default.nix?rgh-link-date=2023-07-19T05%3A59%3A10Z) I added a pnpm package by fetching deps with pnpm. It's pretty simple. What can a `mkPnpmPackage` bring to us? I thought a `fetchPnpmDeps` is easier to use.

This will break as soon as anything in pnpm's store format changes.
