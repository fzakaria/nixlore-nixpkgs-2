From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud25: 25.0.3 -> 25.0.4, nextcloud24: 24.0.9 -> 24.0.10
Date: Thu, 23 Feb 2023 21:35:41 +0000
Message-ID: <217882.c1442462386@nixpkgs.nixlore.dev>
In-Reply-To: <217882@nixpkgs.nixlore.dev>
References: <217882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217882#issuecomment-1442462386
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get
```
$ nix-build -A nextcloud24Packages.apps.notes
these 2 derivations will be built:
  /nix/store/7wj0pdv1hnzfgbm1n2ylw4jns7zzzr4k-source.drv
  /nix/store/493g43rx71cdhrkkg5gqcx5ggghd6mk9-source-patched.drv
building '/nix/store/7wj0pdv1hnzfgbm1n2ylw4jns7zzzr4k-source.drv'...

trying https://github.com/nextcloud/notes/releases/download/v4.5.1/notes.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 5201k  100 5201k    0     0  4586k      0  0:00:01  0:00:01 --:--:-- 10.6M
unpacking source archive /build/notes.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/7wj0pdv1hnzfgbm1n2ylw4jns7zzzr4k-source.drv':
         specified: sha256-rd3uVkVtARX4enRAWm1ivV468lboYZnYe7/zsqaHYpk=
            got:    sha256-WdteA8pDSZ7ba+kngmveHC2KgzyLSB+PomFEZ7/uCC0=
error: 1 dependencies of derivation '/nix/store/493g43rx71cdhrkkg5gqcx5ggghd6mk9-source-patched.drv' failed to build
```
and the same on master. Any idea why?
