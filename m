From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wandb: hardcode git path
Date: Fri, 27 May 2022 03:37:16 +0000
Message-ID: <174832.c1139247574@nixpkgs.nixlore.dev>
In-Reply-To: <174832@nixpkgs.nixlore.dev>
References: <174832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174832#issuecomment-1139247574
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I generally prefer using substituteInPlace instead of patches since patches tend to code rot more quickly in my experience. That said I think this is a positive change, and I'm fine keeping it as a patch file in this case.

I thought about using `substituteInPlace` but there are many instances of `"git` and even of `"git"` that shouldn't be substituted.
