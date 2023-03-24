From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php-fileinfo-8.1.14 fails to build
Date: Fri, 24 Mar 2023 07:07:10 +0000
Message-ID: <200864.c1482349494@nixpkgs.nixlore.dev>
In-Reply-To: <200864@nixpkgs.nixlore.dev>
References: <200864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200864#issuecomment-1482349494
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran:
```
nix build nixpkgs#php.extensions.fileinfo
```

Got it downloaded from cache, so then I ran:
```
nix build nixpkgs#php.extensions.fileinfo --rebuild
```

To rebuild it locally, this (and all of my) system has ZFS both for data and for the store, not for `/`, maybe that makes a difference because there I use `tmpfs` :joy: 

Maybe it's about what filesystem you have on `/tmp` rather on `/nix/store`?
