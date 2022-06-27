From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.systemd
Date: Mon, 27 Jun 2022 13:38:04 +0000
Message-ID: <142472.c1167364973@nixpkgs.nixlore.dev>
In-Reply-To: <142472@nixpkgs.nixlore.dev>
References: <142472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142472#issuecomment-1167364973
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prefixing all the symbols seems to be highly discouraged upstream. The best solution would be static linkers supporting namespacing

> If you want to make static linking work, then please work with the linker people to add a way to add namespacing to static linking. But we are simply not going to rename all our internal symbols.

https://github.com/systemd/systemd/issues/20600#issuecomment-912338965
