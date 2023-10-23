From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go, buildGoModule, buildGoPackage: default to 1.21
Date: Mon, 23 Oct 2023 07:07:57 +0000
Message-ID: <254878.c1774558511@nixpkgs.nixlore.dev>
In-Reply-To: <254878@nixpkgs.nixlore.dev>
References: <254878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254878#issuecomment-1774558511
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think several others as well.  At a quick glance I see traefik, cloudflared, erigon and maybe most of other go-related regressions.  It will get more visibility now that it's newly in nixpkgs master.

There's an interesting question about how exactly we deal with such regressions, in particular who is supposed to discover and resolve them &ndash; and at which stage.  (Fortunately, trivial pinning to 1.20 should work basically always, I think.)
