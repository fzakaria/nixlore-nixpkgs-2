From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riemann_c_client: 1.10.4 -> 1.10.5
Date: Sat, 06 Nov 2021 11:48:44 +0000
Message-ID: <143522.r799438847@nixpkgs.nixlore.dev>
In-Reply-To: <143522@nixpkgs.nixlore.dev>
References: <143522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143522#pullrequestreview-799438847
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

https://github.com/algernon/riemann-c-client/commit/46f9dff29693f89cd804069aea5b600101d25cd6

> Despite the documentation saying so, TLS options were not copied. While in practice this should not have caused any issues, because the options were used and never touched again before returning from the function that should've copied them, it still went against the documentation and against best practices. All options are properly copied now, and the copies free'd when they're no longer in use.

Reviewed-by: bobby285271 <bobby285271@users.noreply.github.com>
