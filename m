From: "aarmn" <aarmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppcheck: fix broken hash
Date: Thu, 03 Nov 2022 22:54:15 +0000
Message-ID: <198938.c1302766738@nixpkgs.nixlore.dev>
In-Reply-To: <198938@nixpkgs.nixlore.dev>
References: <198938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198938#issuecomment-1302766738
X-GitHub-Login: aarmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
sudo nix-channel --list
home-manager https://github.com/nix-community/home-manager/archive/master.tar.gz
nixos https://nixos.org/channels/nixos-unstable
nixpkgs https://nixos.org/channels/nixpkgs-unstable
```

```
sudo nixos-rebuild switch --keep-going --show-trace --upgrade
trying https://github.com/danmar/cppcheck/archive/2.9.1.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 5340k    0 5340k    0     0  1994k      0 --:--:--  0:00:02 --:--:-- 3307k
unpacking source archive /build/2.9.1.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/lip9vi88nd3fvi8z5cq9nn1y9dvwkk17-source.drv':
         specified: sha256-8vwuNK7qQg+pkUnWpEe8272BuHJUaidm8MoGsXVt1X8=
            got:    sha256-bKZOAGInks26NmzlKo1T8NREO9xoF8ZsssNDzyTJwlU=
```

Should I run anything else? Before last build, I ran nix-collect-garbage once as well
