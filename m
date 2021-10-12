From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ocamlPackages.tezos-*: 8.3 -> 10.2
Date: Tue, 12 Oct 2021 18:17:19 +0000
Message-ID: <134424.c941258653@nixpkgs.nixlore.dev>
In-Reply-To: <134424@nixpkgs.nixlore.dev>
References: <134424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134424#issuecomment-941258653
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commits that update libraries that are tightly coupled: bls12-381, tezos, lwt-canceler, json-data-encoding.

You cannot update any of them without updating them all (or introducing a bug in nixpkgs).
