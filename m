From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] confy: 0.6.5 -> 0.7.0
Date: Tue, 01 Aug 2023 14:19:52 +0000
Message-ID: <246048.c1660429176@nixpkgs.nixlore.dev>
In-Reply-To: <246048@nixpkgs.nixlore.dev>
References: <246048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246048#issuecomment-1660429176
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm experiencing hash differences here, on `staging-next`:

```
0.7.0.tar.gz> trying https://git.sr.ht/~fabrixxm/confy/archive/0.7.0.tar.gz
0.7.0.tar.gz>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
0.7.0.tar.gz>                                  Dload  Upload   Total   Spent    Left  Speed
0.7.0.tar.gz> 100 93571    0 93571    0     0   105k      0 --:--:-- --:--:-- --:--:--  105k
error: hash mismatch in fixed-output derivation '/nix/store/zk23m71yzy0y711y1lx4r34fwgkqc99c-0.7.0.tar.gz.drv':
         specified: sha256-ZvIzgCMDfUW9g+qmY0ZIUoEF0PeVmINjOPwilmFzWDk=
            got:    sha256-qOU/rPj7ZhwWafQ3Vx7K41fdAyxz6jMhFUqU3mH5CHo=
error: 1 dependencies of derivation '/nix/store/8q9picd6yil72j9bjv1xgr5bw2fq02zx-confy-0.7.0.drv' failed to build
```
