From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gcc: use standard builder instead of custom builder.sh
Date: Thu, 13 Jul 2023 01:22:24 +0000
Message-ID: <237856.c1633400879@nixpkgs.nixlore.dev>
In-Reply-To: <237856@nixpkgs.nixlore.dev>
References: <237856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237856#issuecomment-1633400879
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(deleted)

Sorry, ignore what I wrote; had uncommitted changes in my tree.

The `enableMultilib=true;` in `gcc_multi`'s wrapper is the problem.  Removing that makes the build succeed.  So I'm getting closer.
