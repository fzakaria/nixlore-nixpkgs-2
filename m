From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] util-linux: 2.37.4 -> 2.38
Date: Sat, 13 Aug 2022 05:56:02 +0000
Message-ID: <179329.c1213775828@nixpkgs.nixlore.dev>
In-Reply-To: <179329@nixpkgs.nixlore.dev>
References: <179329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179329#issuecomment-1213775828
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any chance you could reconsider the decision to make `translateManpages?true` the default?  This PR causes all cross-compilations of `util-linux` to drag in `texlive` and `qemu` (via `gobject-introspection`).
