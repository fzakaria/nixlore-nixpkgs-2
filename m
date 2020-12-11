From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME Combination of rate limit and "account not registered"
Date: Fri, 11 Dec 2020 22:31:24 +0000
Message-ID: <106565.c743461330@nixpkgs.nixlore.dev>
In-Reply-To: <106565@nixpkgs.nixlore.dev>
References: <106565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106565#issuecomment-743461330
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah the account limit (of 5) persists for 24 hours or a week, I can't remember which right now. It's a real bummer that this race condition exists. I think at this point I'm going to implement some sort of lock in the service script itself as there's enough people running into bugs with account creation to ruin the experience of cert creation in 20.09+. Also the systemd mutex work might take a bit longer than anyone wants to wait.
