From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: fix cross compilation for armv7l
Date: Fri, 19 May 2023 16:43:09 +0000
Message-ID: <220204.r1434761266@nixpkgs.nixlore.dev>
In-Reply-To: <220204@nixpkgs.nixlore.dev>
References: <220204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220204#pullrequestreview-1434761266
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM but I'd really like there to be an upstream issue about this.  They shouldn't be passing -m32 to the native compiler just because they're cross compiling for 32 bit.

Reviewed-by: alyssais <alyssais@users.noreply.github.com>
