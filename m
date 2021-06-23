From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sysctl: dynamic inotify watches or higher defaults
Date: Wed, 23 Jun 2021 14:29:39 +0000
Message-ID: <126777.c866888470@nixpkgs.nixlore.dev>
In-Reply-To: <126777@nixpkgs.nixlore.dev>
References: <126777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126777#issuecomment-866888470
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you maybe elaborate that?

The upstream commit formulation is so intricate that I don't dare to give an approximate interpretation here inline.

https://github.com/torvalds/linux/commit/ac7b79fd190b02e7151bc7d2b9da692f537657f3

It reads:

> With inotify instances charged to memcg [since 5.12], the admin can simply set max_user_instances to INT_MAX and let the memcg limits of the jobs limit their inotify instances.

---

> everything above 5.12

... and including 5.12.
