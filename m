From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "river: refactor"
Date: Sun, 02 May 2021 18:20:46 +0000
Message-ID: <121405.c830850319@nixpkgs.nixlore.dev>
In-Reply-To: <121405@nixpkgs.nixlore.dev>
References: <121405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121405#issuecomment-830850319
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> for now just DESTDIR creates folder with manpages and 3 binaries in river derivation folder

There is no need to set DESTDIR:

```
result/
result/etc
result/etc/river
result/etc/river/init
result/bin
result/bin/river
result/bin/riverctl
result/bin/rivertile
result/share
result/share/man
result/share/man/man1
result/share/man/man1/river.1.gz
result/share/man/man1/riverctl.1.gz
result/share/man/man1/rivertile.1.gz
result/share/bash-completion
result/share/bash-completion/completions
result/share/bash-completion/completions/riverctl
result/share/zsh
result/share/zsh/site-functions
result/share/zsh/site-functions/_riverctl
result/share/fish
result/share/fish/vendor_completions.d
result/share/fish/vendor_completions.d/riverctl.fish
```

>  and that one mentioned in zig's github is included in nightly build

2019, release 0.5.0.

https://github.com/ziglang/zig/commit/d6d0bb054219da26a55f880f48f00902a4fbaf56

> we are using 0.7.1 which is stable and miss a lot of features

The __readmie__ recommends 0.7.1, not the master branch.

Nothing of you said makes sense.
