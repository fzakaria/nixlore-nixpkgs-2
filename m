From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankisyncd-rs: allow specifying initial username and password
Date: Fri, 10 May 2024 13:14:07 +0000
Message-ID: <246266.r2050052073@nixpkgs.nixlore.dev>
In-Reply-To: <246266@nixpkgs.nixlore.dev>
References: <246266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246266#pullrequestreview-2050052073
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

oh, this module doesn't define meta.maintainers so I never got pinged (and the folks who created it ages before me neither)

ankisyncd-rs is officially no longer maintained so the ankisyncd module have been deprecated and will be removed in master after 2405 is released (in 3 weeks, replaced by https://github.com/NixOS/nixpkgs/pull/257692 ), so this is probably no longer really worth merging, but sure why not - it might make sense to merge for the 24.05 branch if it's helpful.

Reviewed-by: martinetd <martinetd@users.noreply.github.com>
