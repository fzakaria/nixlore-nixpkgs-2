From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dasel: 1.2.0 -> 1.5.0
Date: Wed, 11 Nov 2020 09:09:31 +0000
Message-ID: <103219.c725301082@nixpkgs.nixlore.dev>
In-Reply-To: <103219@nixpkgs.nixlore.dev>
References: <103219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103219#issuecomment-725301082
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 103219` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- dasel

Dependency fails to build
```
make: Entering directory '/private/tmp/nix-build-git-2.29.2.drv-0/git-2.29.2/contrib/subtree'
make -C ../../ GIT-VERSION-FILE
make[1]: Entering directory '/private/tmp/nix-build-git-2.29.2.drv-0/git-2.29.2'
make[1]: 'GIT-VERSION-FILE' is up to date.
make[1]: Leaving directory '/private/tmp/nix-build-git-2.29.2.drv-0/git-2.29.2'
install -d -m 755 /nix/store/77d2m64lhbvyn97frdwcbnc0zhj7m0w2-git-2.29.2/libexec/git-core
install -m 755 git-subtree /nix/store/77d2m64lhbvyn97frdwcbnc0zhj7m0w2-git-2.29.2/libexec/git-core
asciidoctor -b docbook -d manpage  \
        -agit_version=2.29.2 -I../../Documentation -rasciidoctor-extensions -alitdd='&#x2d;&#x2d;' git-subtree.txt
`/homeless-shelter` is not a directory.
Bundler will use `/private/tmp/nix-build-git-2.29.2.drv-0/bundler20201111-92814-71hhjj92814' as your home directory temporarily.
Traceback (most recent call last):
        9: from /nix/store/jyrmsp8qf6g97rkm9vpg63295l8s3phy-asciidoctor-2.0.10/bin/asciidoctor:18:in `<main>'
        8: from /nix/store/8dv7qr9mmi9s1ggpkal7b4wp6x214q6f-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler.rb:149:in `setup'
        7: from /nix/store/8dv7qr9mmi9s1ggpkal7b4wp6x214q6f-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/runtime.rb:20:in `setup'
        6: from /nix/store/8dv7qr9mmi9s1ggpkal7b4wp6x214q6f-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/runtime.rb:101:in `block in definition_method'
        5: from /nix/store/8dv7qr9mmi9s1ggpkal7b4wp6x214q6f-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/definition.rb:226:in `requested_specs'
        4: from /nix/store/8dv7qr9mmi9s1ggpkal7b4wp6x214q6f-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/definition.rb:237:in `specs_for'
        3: from /nix/store/8dv7qr9mmi9s1ggpkal7b4wp6x214q6f-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/definition.rb:170:in `specs'
        2: from /nix/store/8dv7qr9mmi9s1ggpkal7b4wp6x214q6f-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:80:in `materialize'
        1: from /nix/store/8dv7qr9mmi9s1ggpkal7b4wp6x214q6f-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:80:in `map!'
/nix/store/8dv7qr9mmi9s1ggpkal7b4wp6x214q6f-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:86:in `block in materialize': Could not find nokogiri-1.10.3 in any of the sources (Bundler::GemNotFound)
make: *** [Makefile:86: git-subtree.xml] Error 1
make: Leaving directory '/private/tmp/nix-build-git-2.29.2.drv-0/git-2.29.2/contrib/subtree'
builder for '/nix/store/zxddfcgflyj3ilcnyasd3q56mjbsbwc7-git-2.29.2.drv' failed with exit code 2
cannot build derivation '/nix/store/79mn4xdy5f0ava23xzmcf6jni0q3x3d6-dasel-1.4.0-go-modules.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/n5m41z3lv2g0mlm053iackxp2b3ckcd9-dasel-1.4.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/n5m41z3lv2g0mlm053iackxp2b3ckcd9-dasel-1.4.0.drv' failed
```
