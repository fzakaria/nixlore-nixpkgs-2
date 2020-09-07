From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uwsgi with php plugin doesn't compile
Date: Mon, 07 Sep 2020 18:34:47 +0000
Message-ID: <97352.c688468042@nixpkgs.nixlore.dev>
In-Reply-To: <97352@nixpkgs.nixlore.dev>
References: <97352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97352#issuecomment-688468042
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

trying to fix the issue here
https://github.com/NixOS/nixpkgs/compare/master...gdamjan:fix-uwsgi-php-try1

includes are fine, but php-config returns an empty --ldflags list, so linkig fails with:
```
*** uWSGI building and linking plugin plugins/php ***
[gcc] /nix/store/p9mzbjm5fb1sv2f3gyzjzg5km1afkiwh-uwsgi-2.0.19.1/lib/uwsgi/php_plugin.so
/nix/store/zp4vhfn31ky68xy0s6mssxh4c90z9v9a-binutils-2.31.1/bin/ld: cannot find -largon2
collect2: error: ld returned 1 exit status
```
