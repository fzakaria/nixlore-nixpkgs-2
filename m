From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Sun, 02 Apr 2023 21:53:20 +0000
Message-ID: <209870.c1493448633@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1493448633
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should be fixed now. I'm running a [rebootstrap](https://github.com/NixOS/nixpkgs/pull/209459) overnight to be sure.

Finished.  I built a `bootstrapFiles` using this PR, then used that `bootstrapFiles` to rebuild `stdenv` (also at this PR).

Next push will be a squash.
