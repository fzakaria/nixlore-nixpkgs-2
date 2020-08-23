From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add package mockbob
Date: Sun, 23 Aug 2020 20:20:26 +0000
Message-ID: <93563.c678820139@nixpkgs.nixlore.dev>
In-Reply-To: <93563@nixpkgs.nixlore.dev>
References: <93563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93563#issuecomment-678820139
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Coming back to this, I don't think we should include this in nixpkgs because:
- It doesn't seem to be popular at all (no stars on github at least)
- It's not very useful, it's really only a gimmick without any real use case. In comparison, e.g. cmatrix is at least nice to look at.
- It's a rust package, which makes it a bit more expensive to build, combined with above points, I don't think it's worth the hydra resources

I'll close this because of this, but I think [NUR](https://github.com/nix-community/NUR) would be a pretty good place for this instead
