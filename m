From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv/make-derivation: check that all inputs are of an appropriate type
Date: Thu, 23 Jun 2022 13:42:04 +0000
Message-ID: <157106.c1164424249@nixpkgs.nixlore.dev>
In-Reply-To: <157106@nixpkgs.nixlore.dev>
References: <157106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157106#issuecomment-1164424249
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dschrempf no need to apologise, I think this is just about the most appropriate place for your comment :) 

Unfortunately there isn't really a way to do that with Nix as it is; it would require having code-as-data functionality in Nix to inspect the expression that produced the wrong type of thing; or probably major changes to Nix itself so that it can produce a better error message by itself.
