From: "gergelyfabian" <gergelyfabian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bazel: PATH differs between ctx.actions.run and ctx.actions.run_shell
Date: Wed, 17 Nov 2021 09:22:30 +0000
Message-ID: <94222.c971390093@nixpkgs.nixlore.dev>
In-Reply-To: <94222@nixpkgs.nixlore.dev>
References: <94222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94222#issuecomment-971390093
X-GitHub-Login: gergelyfabian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any workaround available for this issue? E.g. what about built in rules, like sh_binary?
I also think, that most of the rule definitions for most plugins use `.run()` in their implementation, thus making coreutils unavailable when running Bazel over Nix (even though I'm wondering, should you need coreutils, when running with `run()` instead of `run_shell()`?).
