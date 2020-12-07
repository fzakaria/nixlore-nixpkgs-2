From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] IPMIView: update src hash
Date: Mon, 07 Dec 2020 12:07:21 +0000
Message-ID: <106164.c739877665@nixpkgs.nixlore.dev>
In-Reply-To: <106164@nixpkgs.nixlore.dev>
References: <106164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106164#issuecomment-739877665
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, that has does not work for me either:
```
trying https://www.supermicro.com/wftp/utility/IPMIView/Linux/IPMIView_2.17.0_build.200505_bundleJRE_Linux_x64.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   152  100   152    0     0    234      0 --:--:-- --:--:-- --:--:--   234
100  189k    0  189k    0     0   237k      0 --:--:-- --:--:-- --:--:--  237k
hash mismatch in fixed-output derivation '/nix/store/dcibg5lhw552197ckzh3iky61fkjxv9z-IPMIView_2.17.0_build.200505_bundleJRE_Linux_x64.tar.gz':
  wanted: sha256:1k2cjpq73j2d4vnjj7q9b38pbccjmls1qp1zy2vb1iv2yh2d76z6
  got:    sha256:1r0zmk9navx6sivgpxslghq75qpsav9llqc5ckhbrc10n5zakcph
cannot build derivation '/nix/store/q7hqvl4rczwip4f0z8chyc7gqjh7xfkv-IPMIView-2.17.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/q7hqvl4rczwip4f0z8chyc7gqjh7xfkv-IPMIView-2.17.0.drv' failed
```

This URL redirects me to the supermicro home page.
