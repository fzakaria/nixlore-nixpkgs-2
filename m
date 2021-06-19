From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] getmail6: 6.15 -> 6.16
Date: Sat, 19 Jun 2021 14:42:47 +0000
Message-ID: <122951.c864415283@nixpkgs.nixlore.dev>
In-Reply-To: <122951@nixpkgs.nixlore.dev>
References: <122951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122951#issuecomment-864415283
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now get
```
building '/nix/store/pg242nmqskmvwbbkdg1r4kjrl7vadf33-source.drv'...

trying https://github.com/getmail6/getmail6/archive/v6.16.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   124  100   124    0     0   1169      0 --:--:-- --:--:-- --:--:--  1158
100  189k  100  189k    0     0   412k      0 --:--:-- --:--:-- --:--:--  412k
unpacking source archive /build/v6.16.tar.gz
hash mismatch in fixed-output derivation '/nix/store/0klp9580dpqvzma17mim8vkq8yys105m-source':
  wanted: sha256:1y373nzbffjjjs43441cn3wrb0yq1mw2vqixhizbzdacrs45xbfa
  got:    sha256:088gr3ancjnak5rh2p36qs71li9qc9hjsr5bmn092546wpy73wnv
```
Did upstream change the tag? https://github.com/getmail6/getmail6/issues/87
