From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lnd: 0.10.0 -> 0.10.3, enable same features as upstream
Date: Thu, 09 Jul 2020 19:36:25 +0000
Message-ID: <89668.c656312714@nixpkgs.nixlore.dev>
In-Reply-To: <89668@nixpkgs.nixlore.dev>
References: <89668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89668#issuecomment-656312714
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point. I've updated the PR to set `RawTags` and `GoVersion`. We can't reliably determine `Commit` and `CommitHash` so I think it's probably better to omit the so as not to cause confusion.

I mean `Commit` could be set to whatever `rev` we pass to `fetchFromGitHub` but would become inaccurate if `patches` is defined.
