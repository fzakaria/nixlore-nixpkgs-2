From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.sqlparse: fix eval w/o aliases
Date: Fri, 29 Sep 2023 02:24:02 +0000
Message-ID: <257940.r1649958366@nixpkgs.nixlore.dev>
In-Reply-To: <257940@nixpkgs.nixlore.dev>
References: <257940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257940#pullrequestreview-1649958366
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

eval is still failing because ofborg needs to eval nixpkgs before applying this patch to calculate the rebuilds, this should be good

Reviewed-by: figsoda <figsoda@users.noreply.github.com>
