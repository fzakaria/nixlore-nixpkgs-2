From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: Minimise accidental users of `minimal-bootstrap` package set
Date: Sun, 23 Jul 2023 13:22:01 +0000
Message-ID: <244966.c1646839788@nixpkgs.nixlore.dev>
In-Reply-To: <244966@nixpkgs.nixlore.dev>
References: <244966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244966#issuecomment-1646839788
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I would just create a new `meta` field, and then ask other tools to respect it.

See also https://discourse.nixos.org/t/nixpkgs-cli-working-group-member-search/30517 which would give Nixpkgs more direct control over the JSON Repology gets, rather than hoping `nix-env` does what we want.
