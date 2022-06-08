From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: use SRI hash format
Date: Wed, 08 Jun 2022 00:50:24 +0000
Message-ID: <176493.c1149325001@nixpkgs.nixlore.dev>
In-Reply-To: <176493@nixpkgs.nixlore.dev>
References: <176493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176493#issuecomment-1149325001
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



> Honestly, what's the point? Why not wait for the next update where the rebuilds are done anyway?

It is not a problem to me.
(Indeed I was expecting it would generate a mass rebuild.)

> Also, I don't feel good at all if you haven't even built it (the PR descriptions says so) and it doesn't fit CONTRIBUTING

I will put it on Draft, then.

> Our of interest: Why does this cause rebuilds?

Coreutils is not a leaf package; and, even if the expression is morally equivalent, Nix reevaluates it.
