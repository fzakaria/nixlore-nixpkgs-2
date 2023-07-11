From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: reusable assertions
Date: Tue, 11 Jul 2023 16:08:21 +0000
Message-ID: <207187.c1631102876@nixpkgs.nixlore.dev>
In-Reply-To: <207187@nixpkgs.nixlore.dev>
References: <207187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207187#issuecomment-1631102876
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is the type for assertions `types.listOf types.unspecified` instead of something more specific?

https://github.com/NixOS/nixpkgs/commit/d5047faedef254d01a21618224698c190bb67e5b updated the type but didn't model the item type. A submodule for the individual assertion type would be nice.
