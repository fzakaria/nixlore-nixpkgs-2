From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] draft: per-dso .so resolution cache on glibc
Date: Sun, 05 Mar 2023 10:19:04 +0000
Message-ID: <207893.c1455048274@nixpkgs.nixlore.dev>
In-Reply-To: <207893@nixpkgs.nixlore.dev>
References: <207893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207893#issuecomment-1455048274
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rebased to current master, updated to not cache just a path for every needed soname but a search path (so we can properly handle `$ORIGIN` and other linker variables), tested with qtpass to make sure all of this works. it seems to. haven't seen any alignment errors from the linker, @hinshun how did you get these?
