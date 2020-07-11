From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php74: 7.4.7 -> 7.4.8
Date: Sat, 11 Jul 2020 12:56:51 +0000
Message-ID: <92925.c657058864@nixpkgs.nixlore.dev>
In-Reply-To: <92925@nixpkgs.nixlore.dev>
References: <92925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92925#issuecomment-657058864
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mysqlnd` fails to build:

```
php-mysqlnd> applying patch /nix/store/qah4sfz2p2azgh51xs866igyayjbsix1-mysqlnd_fix_compression.patch
php-mysqlnd> patching file ext/mysqlnd/mysqlnd.h
php-mysqlnd> Reversed (or previously applied) patch detected!  Assume -R? [n]
php-mysqlnd> Apply anyway? [n]
php-mysqlnd> Skipping patch.
php-mysqlnd> 1 out of 1 hunk ignored -- saving rejects to file ext/mysqlnd/mysqlnd.h.rej
```
