From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblasCompat: 0.3.20 -> 0.3.21
Date: Sun, 21 Aug 2022 11:11:11 +0000
Message-ID: <186681.c1221524053@nixpkgs.nixlore.dev>
In-Reply-To: <186681@nixpkgs.nixlore.dev>
References: <186681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186681#issuecomment-1221524053
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. When building `python39Packages.scikit-learn` on nixos x86_64:

```
_____________ test_check_n_features_in_after_fitting[KernelPCA()] ______________
[gw6] linux -- Python 3.9.13 /nix/store/6s6bfk8r9ngn2da2kvbv2ad03j01xd26-python3-3.9.13/bin/python3.9
:-1: running the test CRASHED with signal 6
```

(:thinking: might have been a one-off?)
