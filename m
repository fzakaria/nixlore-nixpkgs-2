From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] honggfuzz: install libraries, too
Date: Mon, 17 Apr 2023 18:14:19 +0000
Message-ID: <226592.c1511861887@nixpkgs.nixlore.dev>
In-Reply-To: <226592@nixpkgs.nixlore.dev>
References: <226592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226592#issuecomment-1511861887
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, my 5600X and my M2 Air are about equal &mdash; clocking in at 400,000/exec/second, but only if you use `taskset` to constrain cores properly. The M2 needs it to be constrained to cores 3-7 which are the high-performance cores, while the 5600X needs it to be constrained to cores 0-5 &mdash; which constitute a CCX in the Zen 3 series. However, the Zen 3 benchmark is running under WSL2. Still impressive IMO. This is probably due to a number of things but I estimate the shared L2 on the M2 is making up for a lot of the slack.
