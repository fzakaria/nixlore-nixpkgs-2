From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc13: drop already upstreamed mingwW64 patch
Date: Tue, 06 Jun 2023 07:05:03 +0000
Message-ID: <234887.c1578043275@nixpkgs.nixlore.dev>
In-Reply-To: <234887@nixpkgs.nixlore.dev>
References: <234887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234887#issuecomment-1578043275
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It needs an `mcfgtreads` update (has to happen in a lockstep with default `gcc`. I'll merge this patch as is as it does not make things worse.
