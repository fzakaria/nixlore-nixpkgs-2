From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchPythonRequirements: init (fixed output pypi fetcher)
Date: Mon, 03 May 2021 09:12:38 +0000
Message-ID: <121425.c831131760@nixpkgs.nixlore.dev>
In-Reply-To: <121425@nixpkgs.nixlore.dev>
References: <121425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121425#issuecomment-831131760
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can understand the convenience, however, I do not think we should have this in Nixpkgs. The problem with this, as well as the Rust and Go examples you gave, is that the semantics to fetch the artifacts not trivial is. It won't be trivial to put items in a cache, so Nix can then fetch from them. For reproducibility this aspect is important as well. It is also the reason the Rust and Go functions should be replaced with those that have simpler fetching semantics.
> 
> There are some topics regarding this on this tracker and on Discourse.

Not sure I follow, what makes it unreproducible? If it's pinned by the index date and output hash it should always get the same result and verify if that's the case.
