From: "drdaeman" <drdaeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/maddy: Better description, user and group handling
Date: Thu, 30 Dec 2021 01:50:55 +0000
Message-ID: <150846.c1002839035@nixpkgs.nixlore.dev>
In-Reply-To: <150846@nixpkgs.nixlore.dev>
References: <150846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150846#issuecomment-1002839035
X-GitHub-Login: drdaeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, thank you for this! I was experimenting with MTAs and this came in really handy.

I'm not sure this is in scope for this PR, but may I also suggest adding something like `restartTriggers = [ config.environment.etc."maddy/maddy.conf".source ];` so the service is restarted whenever the configuration changes? Unless, of course, this is not in scope or if someone would say this is not a good idea.
