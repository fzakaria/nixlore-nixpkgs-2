From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs has (SRI?) hashes that the Nix version in use on travis-ci (2.0.4) can't handle
Date: Mon, 01 Jun 2020 13:54:49 +0000
Message-ID: <89275.c636874367@nixpkgs.nixlore.dev>
In-Reply-To: <89275@nixpkgs.nixlore.dev>
References: <89275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89275#issuecomment-636874367
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably add some asserts to `fetchurl` to disallow `sha256 = "<sri-hash>"` and `hash = "<type>:<hash>"` (since the latter isn't SRI).
