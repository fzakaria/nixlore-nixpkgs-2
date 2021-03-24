From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cri-o: 1.20.1 -> 1.21.0
Date: Wed, 24 Mar 2021 20:52:58 +0000
Message-ID: <117468.c806178990@nixpkgs.nixlore.dev>
In-Reply-To: <117468@nixpkgs.nixlore.dev>
References: <117468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117468#issuecomment-806178990
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://logs.nix.ci/?key=nixos/nixpkgs.117468&attempt_id=999bf7a8-4688-4c63-a830-f69aa118cb5b
```
trying https://github.com/cri-o/cri-o/archive/v1.20.2.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   120  100   120    0     0    394      0 --:--:-- --:--:-- --:--:--   393
100 12.4M    0 12.4M    0     0  4535k      0 --:--:--  0:00:02 --:--:-- 5760k
unpacking source archive /build/v1.20.2.tar.gz
hash mismatch in fixed-output derivation '/nix/store/2cli1aawsarn7x2la69nh46i026ijjiv-source':
  wanted: sha256:1hv3p0fqcvcd8wagszi646623vqmj9k05w86rzlfjc9asjp4bvja
  got:    sha256:1zyq0p7swbd53cg4k8za9p6apm60ywfvsyrjhxd34qa0pzg2ffs1
```

The current hash is correct when I try to build this locally.

Update: hash is now failing locally.
