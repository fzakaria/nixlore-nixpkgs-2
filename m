From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages_5_4_hardened.kernel: fix broken KConfig
Date: Tue, 13 Jun 2023 08:40:21 +0000
Message-ID: <235027.r1476595358@nixpkgs.nixlore.dev>
In-Reply-To: <235027@nixpkgs.nixlore.dev>
References: <235027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235027#pullrequestreview-1476595358
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> Quite a few modules are explicitly marked as broken on just 5_4_hardened, so there are probably more to check.

This already improves the situation around hardened kernels notably already. Since all of them pass again, this is good enough to merge IMHO. Unbreaking modules can also be done in follow-up PRs.

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
