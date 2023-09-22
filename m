From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.stringLike: init
Date: Fri, 22 Sep 2023 11:17:24 +0000
Message-ID: <256353.c1731246687@nixpkgs.nixlore.dev>
In-Reply-To: <256353@nixpkgs.nixlore.dev>
References: <256353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256353#issuecomment-1731246687
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Concretely I just have one idea:
All types should return the same result structure every time, no matter what the definitions are. So e.g. for types accepting string-like values and paths, they should always return e.g. strings and nothing else.

More generally I'd like a design document for why we need this many string/path-like types, comparing them and specifying their use cases. And if we can't find a good justification for them, rename/document the types more properly or introduce new types with better semantics.
