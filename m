From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine{Unstable,Staging}: 6.10 -> 6.11
Date: Mon, 21 Jun 2021 08:55:10 +0000
Message-ID: <127627.c864858079@nixpkgs.nixlore.dev>
In-Reply-To: <127627@nixpkgs.nixlore.dev>
References: <127627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127627#issuecomment-864858079
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing a failure on my end:
```
$ NIXPKGS_ALLOW_UNFREE=1 nixpkgs-review rev wine-6.11
[...]
error: hash mismatch in fixed-output derivation '/nix/store/4zli964kl3gs01rhfj5ah2l65x11jjwd-source.drv':
         specified: sha256-XGHssX7Qy2icaOIPLYgdFjrfP7MyiCQC2LV2KvpG57A=
            got:    sha256-dWV2eoI2SZj2ZELZggmIIb6MaxFwEenObyvQLR2KbD0=
error: 1 dependencies of derivation '/nix/store/9m6g7l41gs811dsssmr7mh2f5vq0jfzm-wine-6.11-staging.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rhkn4yrpzis0k7ncsc1vcag54bglglwm-wine-6.11-staging.drv' failed to build
[...]
```
