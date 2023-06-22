From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] draft: ligo: 0.67.1 -> 0.68.0
Date: Thu, 22 Jun 2023 13:07:30 +0000
Message-ID: <238905.c1602609197@nixpkgs.nixlore.dev>
In-Reply-To: <238905@nixpkgs.nixlore.dev>
References: <238905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238905#issuecomment-1602609197
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fetching the source fails now (changed hash), even though ofBorg did succeed.
https://hydra.nixos.org/build/224893727
```
error: hash mismatch in fixed-output derivation '/nix/store/jg1jzbrbqd9wjlmlki7mjjxgd31fjcyd-source.drv':
         specified: sha256-NGjys54VWzgy1SE93/zt8xooJhnZTst3jsjU36yp7Uk=
            got:    sha256-XHfpYX0lXzT15fuFQcmRBhhaKI9Y4bYOy6kXR320BV0=
```

I expect upstream modified the git tag :-/
