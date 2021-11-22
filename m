From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't merge hierarchical options into submodule (or freeform option)
Date: Mon, 22 Nov 2021 16:13:42 +0000
Message-ID: <146882.c975685004@nixpkgs.nixlore.dev>
In-Reply-To: <146882@nixpkgs.nixlore.dev>
References: <146882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146882#issuecomment-975685004
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would prefer for `options.foo."*".x` to just create `x` in the submodule instance where `name` is `"*"`

Isn't that the same behavior as assigning `config.foo."*".x`? Or do you mean something different
