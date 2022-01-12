From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] s2n-tls: 1.3.0 -> 1.3.4
Date: Wed, 12 Jan 2022 18:22:59 +0000
Message-ID: <151273.c1011329787@nixpkgs.nixlore.dev>
In-Reply-To: <151273@nixpkgs.nixlore.dev>
References: <151273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151273#issuecomment-1011329787
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can someone from @NixOS/darwin-maintainers build this (the s2n lib) locally?

ofBorg's errors seem unrelated:

```session
output '/nix/store/kknyif7z0py8h6gybp47fdzp5dgib90h-bootstrap-stage2-stdenv-darwin' is not allowed to refer to the following paths:
  /nix/store/5p5pncjap0kax6jzsh5jxq2nz5h75b7y-zstd-1.5.1
  /nix/store/m4vzwxx1qvvbpslisljzz35xx0n5ay3w-libunistring-0.9.10
  /nix/store/x7x5s166m6dn6vanr0zcwm9pkrprvsbg-libidn2-2.3.2
```

But I'd like to be sure it's not a regression from [v1.3.0 currently building on Hydra](https://hydra.nixos.org/job/nixpkgs/trunk/s2n-tls.x86_64-darwin).
