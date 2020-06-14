From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmlint: fix running rmlint --gui
Date: Sun, 14 Jun 2020 09:43:40 +0000
Message-ID: <90267.c643743110@nixpkgs.nixlore.dev>
In-Reply-To: <90267@nixpkgs.nixlore.dev>
References: <90267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90267#issuecomment-643743110
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So weird, why do not they just build a separate `shredder` executable? Is there an upstream issue? Then we could make a separate package for shredder using `buildPythonApplication`.

But yeah, I would use `wrapPython` as suggested by @Mic92 and https://nixos.org/nixpkgs/manual/#ssec-gnome-common-issues-double-wrapped
