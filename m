From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aerc: 0.7.1 -> 0.8.2
Date: Fri, 11 Mar 2022 21:57:12 +0000
Message-ID: <161665.r907819511@nixpkgs.nixlore.dev>
In-Reply-To: <161665@nixpkgs.nixlore.dev>
References: <161665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161665#pullrequestreview-907819511
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. The new patch also feels cleaner and less of a hack compared to the old version. I feel like it's more of a best practice to simply replace hardcoded paths instead of introducing behavior changes, even small ones - and this new patch fits the criteria.

Reviewed-by: vikanezrimaya <vikanezrimaya@users.noreply.github.com>
