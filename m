From: "ranfdev" <ranfdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueprint-compiler: init at 0.1.0
Date: Tue, 24 May 2022 19:08:55 +0000
Message-ID: <173782.c1136332686@nixpkgs.nixlore.dev>
In-Reply-To: <173782@nixpkgs.nixlore.dev>
References: <173782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173782#issuecomment-1136332686
X-GitHub-Login: ranfdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's this one: https://gitlab.gnome.org/jwestman/blueprint-compiler/-/issues/58.

Adding `gobject-introspection` to `propagatedBuildInputs` fixed the problem when using blueprint-compiler in my app, but as I said, that doesn't fix the problem when running blueprint-compiler from `nix shell`.
