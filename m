From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: fix dangling virtiofsd symlink warning
Date: Fri, 18 Nov 2022 16:33:09 +0000
Message-ID: <200898.r1186418858@nixpkgs.nixlore.dev>
In-Reply-To: <200898@nixpkgs.nixlore.dev>
References: <200898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200898#pullrequestreview-1186418858
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Let's do this conditionally on `!stdenv.isLinux` instead, so that it'll still print the warning if virtiofsd is unexpectedly not produced on Linux.
