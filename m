From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update unstable version naming conventions
Date: Tue, 17 Nov 2020 12:23:38 +0000
Message-ID: <100833.c728892493@nixpkgs.nixlore.dev>
In-Reply-To: <100833@nixpkgs.nixlore.dev>
References: <100833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100833#issuecomment-728892493
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A related discussion to have is how to map attribute names to pnames. Having that would allow looking at the store path or `nix-env -q` output and find back the right attribute.

In that regard, I think we should reserve `_` (underscore) to postfix the pname with variations. For example `nix_unstable`, or `terraform_0_11` would be both the attribute and pname.

For packages that live in a package set like haskellPackages, we can argue whenever those pnames should also include `haskellPackages.` as a prefix to the pname, or not.
