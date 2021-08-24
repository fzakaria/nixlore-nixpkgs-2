From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keycloak service is broken in recent nixpkgs
Date: Tue, 24 Aug 2021 21:16:03 +0000
Message-ID: <135313.c904982598@nixpkgs.nixlore.dev>
In-Reply-To: <135313@nixpkgs.nixlore.dev>
References: <135313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135313#issuecomment-904982598
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are the logs from the upgrade attempt, from the point where the previous service went down:

https://gist.github.com/dhess/8a50e967a0d6a43f36acbc05f27cbc36

It does appear that some database operations failed, though I confess I understand neither Keycloak nor JBoss/Wildfly well enough to understand what, exactly, went wrong.

I'm fairly certain that previous upgrades of our Keycloak service have had similar PostgreSQL failures, but in the past the service eventually always comes up working, just not this time.
