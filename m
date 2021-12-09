From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] litestream: 0.3.6 -> 0.3.7
Date: Thu, 09 Dec 2021 08:45:23 +0000
Message-ID: <149349.r827362163@nixpkgs.nixlore.dev>
In-Reply-To: <149349@nixpkgs.nixlore.dev>
References: <149349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149349#pullrequestreview-827362163
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I built this locally on my M1 Darwin machine and just verified that I can call `litestream version` and `litestream --help` I did not run it against actual database files and/or snapshots since with a minor version bump I don't expect to discover anything that the test suite of Litestream proper wouldn't have caught.

I'm actually not sure what is required or expected when reviewing such PRs but if it builds and can run basics commands and doesn't require any funky platform specifics libraries or linking shenanigans it's fine for me.

Reviewed-by: cideM <cideM@users.noreply.github.com>
