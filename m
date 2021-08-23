From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r-modules: add GitHub only r packages
Date: Mon, 23 Aug 2021 07:10:17 +0000
Message-ID: <93883.c903503217@nixpkgs.nixlore.dev>
In-Reply-To: <93883@nixpkgs.nixlore.dev>
References: <93883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93883#issuecomment-903503217
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, this is great! Is there anything you guys need from me to get started maintaining the package set? What is blocking you?

I think you just need to add some of them to CODEOWNERS for R. It looks like you could add all of `@cfhammill @jbedo @bcdarwin`. Take yourself off if you want.

https://github.com/NixOS/nixpkgs/blob/2689bd2472f25285db834c474344b7a925941f53/.github/CODEOWNERS#L98

> Hydra frequently evaluates https://hydra.nixos.org/jobset/nixpkgs/r-updates. One just needs to push the to-be-evaluated code to the r-updates branch, e.g. via a PR.

Thanks, I didn't know that it needed to go to a specific branch.
