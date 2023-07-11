From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manticoresearch: 5.0.3 -> 6.0.4
Date: Tue, 11 Jul 2023 09:45:24 +0000
Message-ID: <237929.c1630508260@nixpkgs.nixlore.dev>
In-Reply-To: <237929@nixpkgs.nixlore.dev>
References: <237929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237929#issuecomment-1630508260
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build currently fails for me :(

```
manticoresearch> -- Build files have been written to: /build/source/build
manticoresearch> cmake: enabled parallel building
manticoresearch> cmake: enabled parallel installing
manticoresearch> building
manticoresearch> build flags: -j8 SHELL=/nix/store/xfb3ykw9r5hpayd05sr0cizwadzq1d8q-bash-5.2-p15/bin/bash
manticoresearch> installing
manticoresearch> install flags: -j8 SHELL=/nix/store/xfb3ykw9r5hpayd05sr0cizwadzq1d8q-bash-5.2-p15/bin/bash install
manticoresearch> make: *** No rule to make target 'install'.  Stop.
```
