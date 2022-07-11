From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nominatim: init at 4.0.1
Date: Mon, 11 Jul 2022 11:53:43 +0000
Message-ID: <165183.c1180316661@nixpkgs.nixlore.dev>
In-Reply-To: <165183@nixpkgs.nixlore.dev>
References: <165183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165183#issuecomment-1180316661
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mausch was there any particular reason why you chose `postgresql_12` and not `postgresql`?

This should be changed to ``config.services.postgresql.package`` and have an assertions if the latest postgresql versions do not work.
