From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix mdadm monitor service
Date: Tue, 18 May 2021 12:08:39 +0000
Message-ID: <123466.r661977499@nixpkgs.nixlore.dev>
In-Reply-To: <123466@nixpkgs.nixlore.dev>
References: <123466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123466#pullrequestreview-661977499
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for fixing this.

I feel like this PR is [throwing the baby out with the bathwater](https://en.wikipedia.org/wiki/Don%27t_throw_the_baby_out_with_the_bathwater) on the package changes. I **think** the upstream `systemd` unit provides us what we need via `MDADM_MONITOR_ARGS`, we just need to take advantage of it.

That being said I have not actually tested my suggestions, so I suppose if you entirely ignore them you don't need to feel guilty...
