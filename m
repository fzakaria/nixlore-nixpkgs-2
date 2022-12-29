From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] draft: per-dso .so resolution cache on glibc
Date: Thu, 29 Dec 2022 23:49:48 +0000
Message-ID: <207893.c1367641229@nixpkgs.nixlore.dev>
In-Reply-To: <207893@nixpkgs.nixlore.dev>
References: <207893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207893#issuecomment-1367641229
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First, let me say that this is all very interesting and I appreciate the things I'm learning here.

I've read through all the linked materials (incl. @fzakaria 's thoughts and prototypes) and wonder what's the fundamental critique of an [approach](https://stoppels.ch/2022/08/04/stop-searching-for-shared-libraries.html) that leverages nix' stable store locator properties to evict a system that originally was made to accommodate _unstable_ locators with magic?

The above comparison to the other approaches doesn't seem to sufficiently convey that critique, in my view.

Especially, since these seem to approach the problem from first principles.

I'd like to better understand those considerations that lead to the critique and I'm unable to infer. Can you detail?
