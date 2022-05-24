From: "ranfdev" <ranfdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueprint-compiler: init at 0.1.0
Date: Tue, 24 May 2022 11:28:08 +0000
Message-ID: <173782.c1135793611@nixpkgs.nixlore.dev>
In-Reply-To: <173782@nixpkgs.nixlore.dev>
References: <173782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173782#issuecomment-1135793611
X-GitHub-Login: ranfdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> got “No UI files found.” so it does not actually seem to work.

I've never used the `port` subcommand, but I can say I'm using this derivation successfully to compile a [GTK app of mine](https://github.com/ranfdev/Geopard).

> does it even use gobject-introspection for anything?

Yes. Other than the `port` subcommand, `blueprint-compiler compile` uses gir to statically check if the used properties exist
