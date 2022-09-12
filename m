From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/go-autoconfig: init module
Date: Mon, 12 Sep 2022 23:54:25 +0000
Message-ID: <184973.c1244722622@nixpkgs.nixlore.dev>
In-Reply-To: <184973@nixpkgs.nixlore.dev>
References: <184973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184973#issuecomment-1244722622
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

module looks good. the gosum patch isn't referenced and doesn't seem necessary (removing it from the tree didn't break anything).

really don't like the fact that the binary must be run from its store directory to find the templates, that's ... pretty strange? would be much happier if we patched the binary to look in the correct path instead, but if someone with go knowledge disagrees we'll happily drop that point.
