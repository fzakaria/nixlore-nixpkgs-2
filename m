From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Tue, 13 Dec 2022 16:10:17 +0000
Message-ID: <175649.c1348910224@nixpkgs.nixlore.dev>
In-Reply-To: <175649@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#issuecomment-1348910224
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Proposed fix: use `__env` instead of `env` since this is an internal thing. (If Nix doesn't pass along `__`-prefixed variables, then use `structured_env` or whatever)

probably also solves similar errors in the future.

> Or, probably better, just check that `env` is an associative array:

We should maybe do that in addition to the above just to be sure.

> can we assume that?

stdenv always has it IIRC
