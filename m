From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Introduce `types.raw` and `types.unconditional`
Date: Mon, 02 Aug 2021 22:47:02 +0000
Message-ID: <132448.c891382822@nixpkgs.nixlore.dev>
In-Reply-To: <132448@nixpkgs.nixlore.dev>
References: <132448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132448#issuecomment-891382822
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess there's one potential use case of a `types.raw` that doesn't do any processing at all: If the value of an option has the `_type` attribute set to something that messes up the module system. Because it uses `_type = "if"` for `mkIf`'s, and so on. But that's really very niche, I don't expect anybody to run into this.
