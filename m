From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dota 2 no longer works on NixOS after nemestice update
Date: Thu, 24 Jun 2021 16:23:58 +0000
Message-ID: <128021.c867777036@nixpkgs.nixlore.dev>
In-Reply-To: <128021@nixpkgs.nixlore.dev>
References: <128021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128021#issuecomment-867777036
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the linked issue that you have shouldn't be applicable:
```
$ ./result/bin/steam-run bash
$ ls /lib/libcairo.so
/lib/libcairo.so
```
libcairo already exists in steamFHS
