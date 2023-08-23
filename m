From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kernel: fix tpm_crb failed
Date: Wed, 23 Aug 2023 09:20:54 +0000
Message-ID: <250405.c1689599393@nixpkgs.nixlore.dev>
In-Reply-To: <250405@nixpkgs.nixlore.dev>
References: <250405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250405#issuecomment-1689599393
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we need to wait until a patch is actually accepted, because since then there have been another three versions of a different [patch](https://lore.kernel.org/lkml/20230822231510.2263255-1-jarkko@kernel.org/). It seems like there's a risk of breaking other setups by applying a patch that fixes this particular issue but hasn't been checked for what it does on other platforms.
