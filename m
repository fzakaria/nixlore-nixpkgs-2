From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: treewide: unify `export HOME=<writable_dir>`
Date: Sun, 17 Jul 2022 18:09:41 +0000
Message-ID: <181428.c1186582662@nixpkgs.nixlore.dev>
In-Reply-To: <181428@nixpkgs.nixlore.dev>
References: <181428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181428#issuecomment-1186582662
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Random factoid: Gentoo uses HOME=$TMP for builders.

Sometimes tools are very keen on creating something at `$HOME` and either fail or have a graceful fallback. I don't think there would be one-size-fits-all path. I'd say it's fine to leave the way to handle it to individual packages.
