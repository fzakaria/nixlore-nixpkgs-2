From: "johnjameswhitman" <johnjameswhitman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] spidermonkey_91: remove platform restriction
Date: Wed, 08 Jun 2022 21:47:10 +0000
Message-ID: <172376.c1150447166@nixpkgs.nixlore.dev>
In-Reply-To: <172376@nixpkgs.nixlore.dev>
References: <172376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172376#issuecomment-1150447166
X-GitHub-Login: johnjameswhitman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wooo, it works 🎉 thanks @lostnet!

```
➜  nixpkgs git:(spidermac) nix-shell -I nixpkgs=. -p spidermonkey_91

[nix-shell:~/projects/third_party/github.com/lostnet/nixpkgs]$ ls /nix/store/*spidermonkey*/bin
/nix/store/3wq4apjjlk6dz1hmzza841i72mw18hd3-spidermonkey-91.10.0-dev/bin:
js91-config

/nix/store/ibw7jxj3gwwp56j5hdsfzw3mm6p9jh4r-spidermonkey-91.10.0/bin:
js  js91

[nix-shell:~/projects/third_party/github.com/lostnet/nixpkgs]$ which js
/nix/store/ibw7jxj3gwwp56j5hdsfzw3mm6p9jh4r-spidermonkey-91.10.0/bin/js

[nix-shell:~/projects/third_party/github.com/lostnet/nixpkgs]$ js
js> console.log("hello");
hello
js>
```
