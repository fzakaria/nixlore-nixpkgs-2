From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Revert "qutebrowser: 2.5.4 -> 3.0.0""
Date: Sat, 26 Aug 2023 23:12:12 +0000
Message-ID: <251668.c1694519846@nixpkgs.nixlore.dev>
In-Reply-To: <251668@nixpkgs.nixlore.dev>
References: <251668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251668#issuecomment-1694519846
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If anything, the silent data loss occured when #250171 silently caused an irreversible upgrade to peoples' cookies. The longer we leave that on `master` the more people will experience this. By stalling you are causing more of this "cookie loss".

Schema migrations are to be expected when upgrading packages. ***Assuming*** this is a package upgrade, this is a schema migration, and not data loss.

*Reverting* schema migrations / making them forward+backward compatible is left as an issue for upstream to solve, we can't handle every schema out there.

Upstream made this the current version, maintainers upgraded, schemas got migrated. No data loss.
