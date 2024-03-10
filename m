From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: mostly noop: refer to `src.name` or similar in `sourceRoot` where appropriate
Date: Sun, 10 Mar 2024 18:41:00 +0000
Message-ID: <245388.c1987321459@nixpkgs.nixlore.dev>
In-Reply-To: <245388@nixpkgs.nixlore.dev>
References: <245388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245388#issuecomment-1987321459
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please take a look at #294334 for yet another cleanup regarding such hard-coding `sourceRoot` specification.

This is required for #294068, after which non-compliant packages should fail to build, saving future maintenance overhead.
