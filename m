From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php-fileinfo-8.1.14 fails to build
Date: Sun, 13 Nov 2022 06:28:56 +0000
Message-ID: <200864.c1312650335@nixpkgs.nixlore.dev>
In-Reply-To: <200864@nixpkgs.nixlore.dev>
References: <200864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200864#issuecomment-1312650335
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, I rebased `master` and got a different set of derivations that were mad

```
error (ignored): error: cannot unlink '/tmp/nix-build-php-mysqlnd-8.1.12.drv-0/php-8.1.12/ext/standard/tests': Directory not empty
error: 1 dependencies of derivation '/nix/store/d9dq0inr9gmmiyngzgnx7m66bq9kqbzn-php-extra-init-8.1.12.ini.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ckvdx5a1qs0hc3scnpf3029w1ywv5wrn-php-with-extensions-8.1.12.drv' failed to build
error: 1 dependencies of derivation '/nix/store/p0i2xbbg3j34lyzzvfmrs4wj863gvc38-lsp-plugins-1.2.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/x6456bx6i58r2g0ffwdyjndk5qvh7wcd-easyeffects-6.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2iaz8jamllyic9m6nlk2d495bmnj2lpj-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/l1g8q1za879q04b4v4gkgy8vwnm04rf8-nixos-system-lavash-22.11.20221113.dirty.drv' failed to build
```
