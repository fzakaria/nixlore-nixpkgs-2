From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.flake8-future-import: fix build
Date: Sat, 13 Nov 2021 20:14:20 +0000
Message-ID: <144650.c968129669@nixpkgs.nixlore.dev>
In-Reply-To: <144650@nixpkgs.nixlore.dev>
References: <144650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144650#issuecomment-968129669
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does patch fetch work for you? Fails for me as:

```
$ nix build -f. python3Packages.pytest-flake8 -L

eda4ef74c0f25b856fe282742ea206b21e94c24c.patch> trying https://github.com/tholo/pytest-flake8/commit/eda4ef74c0f25b856fe282742ea206b21e94c24c.patch
eda4ef74c0f25b856fe282742ea206b21e94c24c.patch>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
eda4ef74c0f25b856fe282742ea206b21e94c24c.patch>                                  Dload  Upload   Total   Spent    Left  Speed
eda4ef74c0f25b856fe282742ea206b21e94c24c.patch> 100  3155  100  3155    0     0  37639      0 --:--:-- --:--:-- --:--:-- 37559
error: hash mismatch in fixed-output derivation '/nix/store/qnplqiw1cs5c73099virwa7i60krzq9z-eda4ef74c0f25b856fe282742ea206b21e94c24c.patch.drv':
         specified: sha256-/QBKi1nR5pCCEvODf4cmEyxdXihLLJgRUljDloKPLAA=
            got:    sha256-kfll+I9akZM4Vp62Q1M9r2Mvs2TM2Lm5mRkA3aDmAE8=
error: 1 dependencies of derivation '/nix/store/1vjdyv87g6fjdh93p9dascwy8p984xyy-python3.9-pytest-flake8-1.0.7.drv' failed to build
```
