From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.extensions.snuffleupagus: init at 0.7.0
Date: Sat, 22 May 2021 13:06:04 +0000
Message-ID: <120699.c846405694@nixpkgs.nixlore.dev>
In-Reply-To: <120699@nixpkgs.nixlore.dev>
References: <120699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120699#issuecomment-846405694
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

php80Extensions.snuffleupagus fails to build with

```
       > In file included from /build/source/src/snuffleupagus.c:7:
       > /build/source/src/php_snuffleupagus.h:49:2: error: #error Snuffleupagus requires PHP7+ with PCRE support
       >    49 | #error Snuffleupagus requires PHP7+ with PCRE support
       >       |  ^~~~~
       > make: *** [Makefile:208: snuffleupagus.lo] Error 1
       For full logs, run 'nix log /nix/store/c430sjhxg5fykyrnzp3nh7a4n3z2670h-php-snuffleupagus-0.7.0.drv'.
```
