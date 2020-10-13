From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neomutt: Use w3m instead of elinks, since elinks is insecure
Date: Tue, 13 Oct 2020 11:59:17 +0000
Message-ID: <99497.c707690537@nixpkgs.nixlore.dev>
In-Reply-To: <99497@nixpkgs.nixlore.dev>
References: <99497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99497#issuecomment-707690537
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mhm, I somehow think the proper fix would be to fix elinks, as not elinks is insecure but spidermonkey. You can build elinks without spidermonkey support and probably more software would have been unblocked. Did I miss some communication on why that wasn't done instead?
