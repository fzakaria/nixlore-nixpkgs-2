From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS/NixOps docs: use general location mapping support from #174460
Date: Wed, 26 Aug 2026 12:39:09 +0000
Message-ID: <178572.c5425415460@nixpkgs.nixlore.dev>
In-Reply-To: <178572@nixpkgs.nixlore.dev>
References: <178572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178572#issuecomment-5425415460
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The XSL implementation mentioned in this issue no longer exists, but nixos-render-docs/options.py still contains the Nixpkgs/NixOps-specific fallback that this issue intended to remove. NixOS should emit { name, url } declaration mappings through transformOptions, after which the renderer special cases can be removed. The NixOps part appears obsolete.
