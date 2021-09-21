From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gd: 2.3.0 -> 2.3.3
Date: Tue, 21 Sep 2021 23:28:38 +0000
Message-ID: <138417.c924461442@nixpkgs.nixlore.dev>
In-Reply-To: <138417@nixpkgs.nixlore.dev>
References: <138417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138417#issuecomment-924461442
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://aur.archlinux.org/packages/php74-gd/#comment-827056

> Downgrade 'gd' to 2.3.2. In 2.3.3 some macros have been removed and older versions of PHP will not build anymore.
> 
> There are details https://github.com/libgd/libgd/commit/bdc281eadb1d58d5c0c7bbc1125ee4674256df08

I should perhaps revert the staging-21.05 backport before it hits release.

I might be able to apply the fix as a patch to 2.3.2.
