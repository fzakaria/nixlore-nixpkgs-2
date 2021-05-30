From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce Arcan
Date: Sun, 30 May 2021 16:23:32 +0000
Message-ID: <123287.r670849006@nixpkgs.nixlore.dev>
In-Reply-To: <123287@nixpkgs.nixlore.dev>
References: <123287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123287#pullrequestreview-670849006
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With the exception of having the `name`; `gitCommit`; and the `srcs` attributes in a `let` expression. This seems to be the correct way in nixpkgs after doing some searches in the codebase.

gitCommit as you have done is not so useful. It is not a value that apears more than once in the code you uses it, therefore there is no reason to factor it.

> The comment marks in the attribute set that's Arcan's parameter is for (currently unwritten) documentation what the different optional dependencies enables. I haven't seen this done in nixpkgs, but I think this is a good idea.

It is a good idea indeed. Some packages do this for not-so-obvious parameters. That being said, you didn' t do it.

> Statically link the dependencies listed in the OP isn't strictly necessary, and is primarily done for my education. But it enables Arcan to function in more restricted environments.

About static linking, do not rely on it. I refer you to some articles about this issue of bundling dependencies.

https://wiki.gentoo.org/wiki/Why_not_bundle_dependencies

https://blogs.gentoo.org/mgorny/2021/02/19/the-modern-packagers-security-nightmare/
