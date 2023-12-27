From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: web-ext fails to start
Date: Wed, 27 Dec 2023 23:43:53 +0000
Message-ID: <256174.c1870695634@nixpkgs.nixlore.dev>
In-Reply-To: <256174@nixpkgs.nixlore.dev>
References: <256174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256174#issuecomment-1870695634
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wingdeans I think this has been resolved

using 022cbac13d34b6f839b2e2c30837923d8cdab336

```
[kirillvr@osaka:~/nixpkgs]$ nix-build -A web-ext
/nix/store/v8brnsmhzcgiwxslzhmrkvyk9r42c6gm-web-ext-7.9.0

[kirillvr@osaka:~/nixpkgs]$ ./result/bin/web-ext --help
Usage: web-ext.js [options] command

Option values can also be set by declaring an environment variable prefixed
with $WEB_EXT_. For example: $WEB_EXT_SOURCE_DIR=/path is the same as
--source-dir=/path.

```
