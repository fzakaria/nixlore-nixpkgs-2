From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: do not install sys-include headers for cross-compilers.
Date: Fri, 17 Mar 2023 14:20:28 +0000
Message-ID: <219811.c1473918277@nixpkgs.nixlore.dev>
In-Reply-To: <219811@nixpkgs.nixlore.dev>
References: <219811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219811#issuecomment-1473918277
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change has broken `pkgsStatic.netbsd.compat` on staging-next, which is needed for fts, for example by glib.
