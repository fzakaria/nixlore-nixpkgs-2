From: "tadeokondrak" <tadeokondrak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aerc: 0.7.1 -> 0.8.2
Date: Tue, 29 Mar 2022 19:38:06 +0000
Message-ID: <161665.r925146227@nixpkgs.nixlore.dev>
In-Reply-To: <161665@nixpkgs.nixlore.dev>
References: <161665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161665#pullrequestreview-925146227
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good.

It seems like the patch could instead be replaced with a simple replacement of `/usr/share/aerc/` with `$out/share/aerc/`. It would leave the extra /usr/local path, but that shouldn't cause any issues.

Reviewed-by: tadeokondrak <tadeokondrak@users.noreply.github.com>
