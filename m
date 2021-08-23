From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keycloak service is broken in recent nixpkgs
Date: Mon, 23 Aug 2021 10:36:37 +0000
Message-ID: <135313.c903648653@nixpkgs.nixlore.dev>
In-Reply-To: <135313@nixpkgs.nixlore.dev>
References: <135313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135313#issuecomment-903648653
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does indeed sound like the connection to the database was lost and it reverted to using the embedded one. I'll see if I can reproduce it and if the default module configuration has to be updated.

Ahh, that sounds like a very plausible explanation for what's going on. When the service finally starts, it comes up with no obvious errors, but it's so verbose, I didn't notice whether it mentioned the database location.

I'll take a look at the logs more carefully when I have a chance.
