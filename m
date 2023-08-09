From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: Add more ways to map over/to attrsets
Date: Wed, 09 Aug 2023 20:27:18 +0000
Message-ID: <197004.c1672100537@nixpkgs.nixlore.dev>
In-Reply-To: <197004@nixpkgs.nixlore.dev>
References: <197004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197004#issuecomment-1672100537
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is a good change generally, but each function should have:
- A separate PR, so we can merge it more incrementally. In particular `imapAttrs` would be great on its own, whereas the others might need more design discussion
- A type for each function (just add a `Type:` as with the other lib functions)
- Tests
