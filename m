From: "Dessix" <Dessix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetry: 1.4.2 -> 1.5.1
Date: Tue, 04 Jul 2023 11:28:26 +0000
Message-ID: <241458.c1620072260@nixpkgs.nixlore.dev>
In-Reply-To: <241458@nixpkgs.nixlore.dev>
References: <241458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241458#issuecomment-1620072260
X-GitHub-Login: Dessix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Every changed attribute should roughly receive its own commit. So one commit per plugin for example.

I was avoiding this because that left multiple commits wherein each one was broken; if you'd prefer, I can indeed split them out.

>> poetry-core: 1.5.1 -> 1.6.1
> That's too big a change for master.

They barely have support for anything less. Note that 3 months ago it was at 1.6.0, as included in @dotlambda's [previous incarnation of this PR](https://github.com/NixOS/nixpkgs/pull/233393/files#diff-1e6bf80c8cd719f30a6f001e8aa296035de88b1cdb8840b953cd66b5f203a44eR35). Multiple breaking bugs and performance regressions were addressed since 1.5.1, making the version in-Nixpkgs currently dangerous to use.
