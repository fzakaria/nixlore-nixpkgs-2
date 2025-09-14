From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Add option to pre-compress assets
Date: Sun, 14 Sep 2025 09:20:55 +0000
Message-ID: <239198.c3289381192@nixpkgs.nixlore.dev>
In-Reply-To: <239198@nixpkgs.nixlore.dev>
References: <239198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239198#issuecomment-3289381192
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At least transfer size wise is it noticeable. See the original post for (old, but probably comparable) numbers.

First of all, no measurement of the timings, i.e. what the actual impact is when using on-the-fly compression. Then, what are the compression parameters used for on-the-fly vs. build-time compression (and the timing-differences when using actually equivalent configuration)?

Btw, what's the reason for doing this in nixpkgs instead of when building the upstream tarball?

The one thing I'm interested in is that this isn't the default considering the build-time compression speeds this will make testing cycles way more annoying.

I'll defer the decisionmaking to someone else from the maintainer team though.
