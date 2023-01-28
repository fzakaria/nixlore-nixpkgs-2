From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] make-derivation.nix: allow equality-test of meta-check-failing derivations
Date: Sat, 28 Jan 2023 08:06:10 +0000
Message-ID: <213096.c1407326973@nixpkgs.nixlore.dev>
In-Reply-To: <213096@nixpkgs.nixlore.dev>
References: <213096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213096#issuecomment-1407326973
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also improves the [eval report](https://github.com/NixOS/nixpkgs/pull/213096/checks?check_run_id=10945518541) numbers by 5%-10%, which is totally plausible.

The only [eval changes](https://gist.github.com/GrahamcOfBorg/3bd797445c5328ff0e94f37ad9da373c) are:

- `nixos-install-tools`, since it is a verbatim copy of `nixpkgs/lib`
- `tests.nixos-functions.nixos-test`, since it depends on `nixos-install-tools`
