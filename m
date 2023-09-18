From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/sudo: Add support for sudo-rs
Date: Mon, 18 Sep 2023 12:53:51 +0000
Message-ID: <253876.c1723348529@nixpkgs.nixlore.dev>
In-Reply-To: <253876@nixpkgs.nixlore.dev>
References: <253876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253876#issuecomment-1723348529
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nobody is asking you to maintain sudo-rs?

I think the problem is that the sudo module is modified, so as a maintainer of sudo you'll have to always watch out for sudo-rs compatibility when touching that at least.

We had a similar issue with forgejo/gitea (which used to share a module) which eventually lead to incompatibilities with the former (and as a result it was decided to duplicate the module).
