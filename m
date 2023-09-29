From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: fail when `nixpkgs.config` is set with explicit `pkgs`, remove all `nixpkgs.config` usages in in-tree modules
Date: Fri, 29 Sep 2023 20:33:20 +0000
Message-ID: <257458.c1741457548@nixpkgs.nixlore.dev>
In-Reply-To: <257458@nixpkgs.nixlore.dev>
References: <257458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257458#issuecomment-1741457548
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: for removing the vim option from GNOME. It was [introduced](https://github.com/NixOS/nixpkgs/commit/e01c15d433cdaacca0c0525a29ce304b3832d16a) to avoid GTK 2 variant but I would hope that is the default these days. If not, we should probably do that – it would be nice to get GTK 2 out of graphical installation ISO.
