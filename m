From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add TabNine cli and completion-tabnine vim plugin
Date: Thu, 01 Oct 2020 17:34:59 +0000
Message-ID: <99264.c702288892@nixpkgs.nixlore.dev>
In-Reply-To: <99264@nixpkgs.nixlore.dev>
References: <99264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99264#issuecomment-702288892
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should have built the unfree packages:
```
[nix-shell:/home/jon/.cache/nixpkgs-review/pr-99264-2]$ nix-build ./nixpkgs/ -A tabnine
these derivations will be built:
  /nix/store/jghiqgm6a1hwdws81w9dwxqdrplz84wd-TabNine.drv
  /nix/store/8va6xq5rflfvkn8vcw8vnwrb783gygnh-tabnine-3.1.1.drv
building '/nix/store/jghiqgm6a1hwdws81w9dwxqdrplz84wd-TabNine.drv'...

trying https://update.tabnine.com/3.1.1/x86_64-unknown-linux-musl/TabNine
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 15.1M  100 15.1M    0     0  7414k      0  0:00:02  0:00:02 --:--:-- 7414k
hash mismatch in fixed-output derivation '/nix/store/0l29blcimkb75b87r1xqlri6sqba198p-TabNine':
  wanted: sha256:0p366iz1sdby289ldblq7rag90s08j47m0p2n4kg82a8ib5izrf3
  got:    sha256:13iram89cxym8s3q2sa925gprwsb3y70q3fxp92i9n1kcijnsac5
```
