From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keycloak service is broken in recent nixpkgs
Date: Wed, 25 Aug 2021 13:38:58 +0000
Message-ID: <135313.c905510078@nixpkgs.nixlore.dev>
In-Reply-To: <135313@nixpkgs.nixlore.dev>
References: <135313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135313#issuecomment-905510078
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, my fault. In my defense, I think this sort of thing isn't well explained for people who follow `nixpkgs-unstable` (which is probably an appreciable percentage of `nixpkgs` users), but it's no excuse not to read the docs more carefully.

What would you suggest I do in my particular situation? Assuming I want to keep Keycloak updated to the latest version but don't particularly care about the version of PostgreSQL I'm using, should I:

* Explicitly set `system.stateVersion` to `21.05` and downgrade the version of PostgreSQL I'm using? If so, what package name should I use?
* Explicitly set `system.stateVersion` to `21.11` and do a manual migration of my previous PostgreSQL DBs?
* Just use this opportunity to perform the Aurora RDS migration I was planning to do anyway?
* Something else?

Thanks for the help, all!
