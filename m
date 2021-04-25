From: "thatsmydoing" <thatsmydoing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot forward ports; iptables does not recognize `--to-destination` option
Date: Sun, 25 Apr 2021 18:57:01 +0000
Message-ID: <120069.c826372433@nixpkgs.nixlore.dev>
In-Reply-To: <120069@nixpkgs.nixlore.dev>
References: <120069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120069#issuecomment-826372433
X-GitHub-Login: thatsmydoing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd recommend you unlock kernel modules and if it succeeds, check the difference in iptables modules.

Just a wild guess, but have you tried adding `ipt_DNAT` / `xt_nat`?
