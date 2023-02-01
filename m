From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Wed, 01 Feb 2023 06:04:34 +0000
Message-ID: <209870.c1411513139@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1411513139
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I have a solution that will make everybody happy: no patches to gcc and does not use nonexistent-sysroot at all.

I'm running some test builds overnight (I'll undraftify this once I do that) and will clean it up in the morning, but the key insight is in:

- https://github.com/NixOS/nixpkgs/pull/213909
