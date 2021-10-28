From: "djanatyn" <djanatyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xlife: 6.7.5 -> 6.7.6
Date: Thu, 28 Oct 2021 12:37:51 +0000
Message-ID: <143290.c953803888@nixpkgs.nixlore.dev>
In-Reply-To: <143290@nixpkgs.nixlore.dev>
References: <143290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143290#issuecomment-953803888
X-GitHub-Login: djanatyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested:
```
$(nix-build -A xlife https://github.com/r-ryantm/nixpkgs/archive/73892924e0b9b75b236713b2ded962df2153fc31.tar.gz)/bin/xlife
this derivation will be built:                                                                                                                                                                                                                 
  /nix/store/bva9jm6327g4zcxmb6rw2nqbkafva1x7-xlife-6.7.6.drv
...
```
https://user-images.githubusercontent.com/523628/139255913-79d60058-39c5-4ca7-a9ff-cb1f1ef45e03.mp4

Looks good!
