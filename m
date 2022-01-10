From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {redshift,gammastep}: do not double wrap & redshift-wlr: remove
Date: Mon, 10 Jan 2022 18:29:26 +0000
Message-ID: <152137.c1009214143@nixpkgs.nixlore.dev>
In-Reply-To: <152137@nixpkgs.nixlore.dev>
References: <152137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152137#issuecomment-1009214143
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This gives me an idea.

In case someone's interested in improving the module: It might make sense to add `meta.mainProgram` (s. `doc/stdenv/meta.chapter.md`) and let `services.redshift.executable` default to `cfg.package.meta.mainProgram`.

No guarantee that such a PR will be accepted but it sounds like a good idea to me.
