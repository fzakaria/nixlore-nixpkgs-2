From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: Introduce ldflags argument
Date: Fri, 04 Jun 2021 23:54:43 +0000
Message-ID: <125520.c855137966@nixpkgs.nixlore.dev>
In-Reply-To: <125520@nixpkgs.nixlore.dev>
References: <125520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125520#issuecomment-855137966
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I won't be doing the backport myself but I'd suggest that it be backported with https://github.com/NixOS/nixpkgs/pull/125597 to limit the number of rebuilds.
