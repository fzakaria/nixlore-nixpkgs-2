From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: mostly noop: refer to `src.name` or similar in `sourceRoot` where appropriate
Date: Tue, 01 Aug 2023 20:35:33 +0000
Message-ID: <245388.c1661053575@nixpkgs.nixlore.dev>
In-Reply-To: <245388@nixpkgs.nixlore.dev>
References: <245388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245388#issuecomment-1661053575
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did use `finalAttrs` in the expression that used them already, I was trying to do the minimal change...

I know, but what I'm saying here is a bit different... I'm saying that we should avoid using `rec` when `finalAttrs` can be used.
