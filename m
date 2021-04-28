From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] discourse: Add package and NixOS module
Date: Wed, 28 Apr 2021 13:34:58 +0000
Message-ID: <116074.c828460046@nixpkgs.nixlore.dev>
In-Reply-To: <116074@nixpkgs.nixlore.dev>
References: <116074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116074#issuecomment-828460046
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, technically it's possible. It would add more work to the infra team (Eelco, Graham and a tiny bit of me) so I would prefer to avoid it. We did have to upgrade from the free hosted plan so it's starting to become more attractive though.

The best thing you or somebody else could do is to run an instance of your own and gather notes on all the administrative knowledge that is needed to keep it up and running. How often are there upgrades, how hard is it to keep up to date, how do you handle backup and restore, ... That way if we need to migrate we don't have to start from zero.
