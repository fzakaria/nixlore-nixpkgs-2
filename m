From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Thu, 06 Apr 2023 21:03:17 +0000
Message-ID: <209870.c1499628464@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1499628464
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pkgsMusl.stdenv is broken since this PR on x86_64-linux.

> @amjoseph-nixpkgs Could this have broken the GCC build for darwin?

After 23.05 I'm going to start a list of "please consider testing these" expressions for future `stdenv` refactors.  If you have additional recommendations please mention them here:

- https://github.com/NixOS/nixpkgs/issues/225048
