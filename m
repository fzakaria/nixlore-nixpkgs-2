From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update unstable version naming conventions
Date: Tue, 19 Jan 2021 11:17:53 +0000
Message-ID: <100833.c762777384@nixpkgs.nixlore.dev>
In-Reply-To: <100833@nixpkgs.nixlore.dev>
References: <100833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100833#issuecomment-762777384
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand why we can't change that builtin to match what we want.

Compatibility.

> That function is terrible by design and cannot really be fixed 

There is nothing broken about that function. It exposes exactly the semantics that `nix-env` uses to split names and versions. So starting a version with a letter is by definition wrong.
