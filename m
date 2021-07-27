From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] R: 4.0.4 -> 4.1.0
Date: Tue, 27 Jul 2021 04:44:44 +0000
Message-ID: <127798.c887204550@nixpkgs.nixlore.dev>
In-Reply-To: <127798@nixpkgs.nixlore.dev>
References: <127798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127798#issuecomment-887204550
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know anyone on the core team personally, filing a bug seems like the most practical option.

I think we can either just merge it in anyway, and break R for anyone running R and Nix on aarch64 platforms, or patch out the test that is failing. My guess is that the issue with numerical precision is bad for reproducible research involving precise use of doubles and floats, but fine for almost everything else.
