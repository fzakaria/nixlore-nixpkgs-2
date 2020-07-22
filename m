From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rakudo: 2020.06 -> 2020.07
Date: Wed, 22 Jul 2020 13:09:37 +0000
Message-ID: <93639.c662443226@nixpkgs.nixlore.dev>
In-Reply-To: <93639@nixpkgs.nixlore.dev>
References: <93639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93639#issuecomment-662443226
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you split this up into three commits, since `moarvm` and `nqp` are also top-level attributes?

No problem, but keep in mind that the packages are co-dependent. https://github.com/NixOS/nixpkgs/pull/91354

I'll look at including moarvm and nqp in the rakudo derivation to make this more obvious and easier.
