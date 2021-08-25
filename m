From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keycloak service is broken in recent nixpkgs
Date: Wed, 25 Aug 2021 21:23:14 +0000
Message-ID: <135313.c905885628@nixpkgs.nixlore.dev>
In-Reply-To: <135313@nixpkgs.nixlore.dev>
References: <135313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135313#issuecomment-905885628
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, what @mohe2015 said. If you want to upgrade to the latest PostgreSQL version, however, it's not that hard either. Here is the script I use to perform the upgrade:

Thanks for this script. I'll stick with 11.x for now as I'm eventually going to migrate to RDS Aurora, anyway, which is compatible with PostgreSQL 12.3 but not 13.x just yet.
