From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/networkd: cannot use the option DNSDefaultRoute=
Date: Mon, 29 Jun 2020 16:54:15 +0000
Message-ID: <91761.c651240864@nixpkgs.nixlore.dev>
In-Reply-To: <91761@nixpkgs.nixlore.dev>
References: <91761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91761#issuecomment-651240864
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are more options missing and not only for the "[Network]" section of .network files.

I can submit a PR that updates options according to the man pages. Would that be OK?

That means I would remove some options that do not appear in the man page. For example, `OriginalName` is one of them (cf https://github.com/NixOS/nixpkgs/commit/aa251bbc3e39e19cb9a897793e66d6d3edb940d6). @eadwu: I cannot find the option `OriginalName` in the `[LINK] SECTION OPTIONS` of the `man systemd.link` for `systemd 245`. Am I missing something?
