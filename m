From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mu: enable AOT native-comp for emacs lisp
Date: Thu, 06 Oct 2022 02:28:11 +0000
Message-ID: <194281.c1269224685@nixpkgs.nixlore.dev>
In-Reply-To: <194281@nixpkgs.nixlore.dev>
References: <194281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194281#issuecomment-1269224685
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even our regular emacs packages (under emacsPackages) require nativecomp

They have infra for native comp since https://github.com/NixOS/nixpkgs/commit/a7cb8e36ac17526ffc2255c9c48c94be675c4d67, not a hook though.

> they should simply use the same hook/helper

Yeah, that is also a good idea.

I will mark this as draft to prevent it from being merged.
