From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfdyndns: 0.0.4 -> 0.2.0
Date: Wed, 27 Sep 2023 15:49:18 +0000
Message-ID: <253732.c1737663166@nixpkgs.nixlore.dev>
In-Reply-To: <253732@nixpkgs.nixlore.dev>
References: <253732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253732#issuecomment-1737663166
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey, just wondering if the git dependency cant be removed ? That would save us from committing the lockfile to the repo ?

The git deps are only for [patching](https://github.com/nrdxp/cfdyndns/blob/master/Cargo.toml#L21-L22) two crates from crates.io which are both required fixes for the time being, unless or until the upstream PRs are merged.

> I was thinking that maybe in the future, the module needs to be changed a bit so as to enable several domains. Right now a token is only available per domain.

You should be able to generate a CF token that has access to multiple DNS zones on your account. It's up to the user to scope their tokens correctly. Or are you talking about using different tokens from disperate CF accounts entirely?
