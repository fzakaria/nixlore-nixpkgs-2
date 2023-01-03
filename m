From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polaris: 0.13.5 -> 0.14.0
Date: Tue, 03 Jan 2023 00:58:04 +0000
Message-ID: <203146.c1369300072@nixpkgs.nixlore.dev>
In-Reply-To: <203146@nixpkgs.nixlore.dev>
References: <203146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203146#issuecomment-1369300072
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, there is a `npmDepsHash` mismatch between my local checkout and master, but master and 22.11 produces the same hash. Seems like I got bit by the cached fixed-derivation npm deps output produced by my pre-stable buildNpmPackage checkout. I updated the deps hash with a force push.


@ofborg build polaris
