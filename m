From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate to -fno-common
Date: Tue, 19 Oct 2021 20:11:18 +0000
Message-ID: <110571.c947068477@nixpkgs.nixlore.dev>
In-Reply-To: <110571@nixpkgs.nixlore.dev>
References: <110571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110571#issuecomment-947068477
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gentoo recently transitioned to `-fno-common` `gcc`: it required about 1000 package fixes: https://bugs.gentoo.org/705764.

I expect about the same amount of fixes (or more) in `nixpkgs`. +1 for having an occasional hydra run to be able to see an extent of the pending work.
