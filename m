From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [exploratory] Module system `types.record`, `types.fix`
Date: Wed, 14 Aug 2024 14:38:05 +0000
Message-ID: <257511.c2288972253@nixpkgs.nixlore.dev>
In-Reply-To: <257511@nixpkgs.nixlore.dev>
References: <257511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257511#issuecomment-2288972253
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should forget about `types.fix` for now and make `record` good, with [optional fields](https://github.com/NixOS/nixpkgs/pull/257511/files#r1717054455) and by improving one or two error messages. Add docs and it should be good.
More importantly, I see now that it is worth having, and worth having `record` by itself.
