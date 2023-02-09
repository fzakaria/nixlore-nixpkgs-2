From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.flax` was broken by fe0048c7f8
Date: Thu, 09 Feb 2023 20:34:44 +0000
Message-ID: <215556.c1424779818@nixpkgs.nixlore.dev>
In-Reply-To: <215556@nixpkgs.nixlore.dev>
References: <215556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215556#issuecomment-1424779818
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samuela That commit is from the regular Python batch updates. While we try to fix as many build failures as possible we can't guarantee every package continues to work. I suggest you file a PR reverting that change.
