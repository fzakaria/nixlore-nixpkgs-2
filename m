From: "IslandUsurper" <IslandUsurper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] erlang: cross compile support
Date: Sun, 18 Aug 2024 04:07:03 +0000
Message-ID: <222407.c2295102280@nixpkgs.nixlore.dev>
In-Reply-To: <222407@nixpkgs.nixlore.dev>
References: <222407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222407#issuecomment-2295102280
X-GitHub-Login: IslandUsurper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That last commit almost certainly could be done better. I thought splicing meant that we didn't have to use `pkgsBuildHost` directly when using inputs in different places.

Still can't build `ex_doc` because something gets messed up in the fixupPhase.
