From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deltachat-desktop: remove noop override
Date: Thu, 20 Jul 2023 19:57:27 +0000
Message-ID: <239666.c1644517967@nixpkgs.nixlore.dev>
In-Reply-To: <239666@nixpkgs.nixlore.dev>
References: <239666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239666#issuecomment-1644517967
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, I still don't think keeping the patch makes sense in this case, since `libdeltachat` is only consumed by `deltachat-desktop` and `kdeltachat`, and we are having to ship a very large Cargo.lock for this

So you suggest shipping a broken deltachat-desktop?
 
> Also, the build failure could have been mitigated if anyone ran nixpkgs-review on #242425

There is no build failure. Its functionality might be slightly broken though.
