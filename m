From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disfetch: 2.2 -> 2.4
Date: Wed, 28 Jul 2021 19:59:12 +0000
Message-ID: <131766.c888581850@nixpkgs.nixlore.dev>
In-Reply-To: <131766@nixpkgs.nixlore.dev>
References: <131766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131766#issuecomment-888581850
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This results in a hash-mismatch on my side:

```
source> trying https://github.com/llathasa-veleth/disfetch/archive/2.4.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source> 100   129  100   129    0     0    614      0 --:--:-- --:--:-- --:--:--   614
source> 100  6549    0  6549    0     0  13904      0 --:--:-- --:--:-- --:--:-- 13904
source> unpacking source archive /build/2.4.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/av1yzqrm91zdblzbg7qckgw8yl1xyj5q-source.drv':
         specified: sha256-dst/k62w+3uTDdR0ZpSYt6pahx3aMQn4NFeRXHdNFTY=
            got:    sha256-C56X+WFuIwC429o7HS6nIaZLzkC33QKqPlzZDtVY+Ak=
error: 1 dependencies of derivation '/nix/store/kz90ydfmxw944ciypzb8jk04bs1i13lh-disfetch-2.4.drv' failed to build

```

cc @ryantm
