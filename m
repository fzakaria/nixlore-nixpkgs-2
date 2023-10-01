From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: default to v15 in 23.11
Date: Sun, 01 Oct 2023 12:56:02 +0000
Message-ID: <254268.c1742073204@nixpkgs.nixlore.dev>
In-Reply-To: <254268@nixpkgs.nixlore.dev>
References: <254268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254268#issuecomment-1742073204
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry to come up with this now, i haven't seen this PR before it got merged. I think users will probably get confused that `services.postgresql.ensureUsers`/`ensureDatabases` will not "just" work (see #216989 for context). imo we should use postgresql 14 for less confusion (it's okay if you feel different)
