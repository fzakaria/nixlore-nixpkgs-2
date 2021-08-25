From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keycloak service is broken in recent nixpkgs
Date: Wed, 25 Aug 2021 18:23:25 +0000
Message-ID: <135313.c905769494@nixpkgs.nixlore.dev>
In-Reply-To: <135313@nixpkgs.nixlore.dev>
References: <135313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135313#issuecomment-905769494
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, yeah, this assumes you make sure that you're running the new version of PostgreSQL you want to move to. You should also make a backup of the old database before running it, just to be safe. That's a bit outside the scope, though. I just wanted a simple script to perform the actual migration and I've used it several times without any issues.
