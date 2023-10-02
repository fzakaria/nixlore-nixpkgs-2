From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-runner: ssh is using the system global ssh_config, and a non-sensical location for known_hosts
Date: Mon, 02 Oct 2023 21:57:50 +0000
Message-ID: <258678.c1743827819@nixpkgs.nixlore.dev>
In-Reply-To: <258678@nixpkgs.nixlore.dev>
References: <258678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258678#issuecomment-1743827819
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess loading the global ssh_config makes sense since github runner doesn't encourage/enforce/anything any sort of sandboxing.

However, I'm pretty stumped on why SSH is using `/.ssh/known_hosts` instead of `$HOME/.ssh/known_hosts`.
