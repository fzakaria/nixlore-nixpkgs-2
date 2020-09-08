From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uwsgi with php plugin doesn't compile
Date: Tue, 08 Sep 2020 15:07:55 +0000
Message-ID: <97352.c688941693@nixpkgs.nixlore.dev>
In-Reply-To: <97352@nixpkgs.nixlore.dev>
References: <97352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97352#issuecomment-688941693
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

more success with these changes https://github.com/NixOS/nixpkgs/compare/master...gdamjan:fix-uwsgi-php-try2 now uwsgi compiles and links fine, but at runtime it fails with

```
!!! UNABLE to load uWSGI plugin: /nix/store/pd2031xdjprr1vlwphm1f9l41zkdyif1-uwsgi-2.0.19.1/lib/uwsgi/php_plugin.so: undefined symbol: php_session_create_id !!!
```
