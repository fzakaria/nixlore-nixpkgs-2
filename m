From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rnote, poppler: update
Date: Fri, 28 Oct 2022 18:55:34 +0000
Message-ID: <194232.c1295346359@nixpkgs.nixlore.dev>
In-Reply-To: <194232@nixpkgs.nixlore.dev>
References: <194232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194232#issuecomment-1295346359
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Any idea what could be causing this?
> 
> I'll try my luck and will report back. Let's move the bump to 0.5.6 to a different PR for now.

You have to add `clang` to `nativeBuildInputs`.
By the way, `libclang.lib` is the same as `clang.cc.lib`.
