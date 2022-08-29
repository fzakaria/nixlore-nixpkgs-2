From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfp: 0.5.5 -> 1.0.0
Date: Mon, 29 Aug 2022 20:34:24 +0000
Message-ID: <188847.c1230832354@nixpkgs.nixlore.dev>
In-Reply-To: <188847@nixpkgs.nixlore.dev>
References: <188847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188847#issuecomment-1230832354
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15:
```
/tmp/nix-build-zfp-1.0.0.drv-0/source/examples/diffusion.cpp:31:61: error: _Float16 is not supported on this target
  typedef zfp::array2< double, zfp::codec::generic2<double, _Float16> > array2h;
                                                            ^
```
