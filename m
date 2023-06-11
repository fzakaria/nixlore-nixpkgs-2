From: "deemp" <deemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: New functions for pkgs.haskell.lib
Date: Sun, 11 Jun 2023 20:54:05 +0000
Message-ID: <225945.c1586333530@nixpkgs.nixlore.dev>
In-Reply-To: <225945@nixpkgs.nixlore.dev>
References: <225945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225945#issuecomment-1586333530
X-GitHub-Login: deemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, it is [possible](https://github.com/numtide/devshell/pull/261) to pass all `*inputs` from a `shellFor` derivation to a `mkShell` via `packagesFrom`.
