From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prefetch-yarn-deps: add `fixup-yarn-lock` command to fixup a yarn.lock
Date: Wed, 01 Feb 2023 22:49:15 +0000
Message-ID: <214062.c1412846955@nixpkgs.nixlore.dev>
In-Reply-To: <214062@nixpkgs.nixlore.dev>
References: <214062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214062#issuecomment-1412846955
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would prefer to keep the fixup lockfile separate to keep the part that runs inside the Fixed-Output Derivations as simple as possible.
Maybe it can reference shared code though.
