From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] x11/xorg: stdenv.lib -> lib in meta generator
Date: Sun, 10 Jan 2021 13:00:05 +0000
Message-ID: <108935.c757472467@nixpkgs.nixlore.dev>
In-Reply-To: <108935@nixpkgs.nixlore.dev>
References: <108935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108935#issuecomment-757472467
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The library does not depend on stdenv, that stdenv exposes lib is
an artifact of the ancient origins of nixpkgs.

I've always wondered why it's exposed in two places.
Would it make sense to do this change treewide?
