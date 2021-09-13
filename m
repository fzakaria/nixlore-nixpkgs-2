From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrs: 0.8.10 -> 0.8.11
Date: Mon, 13 Sep 2021 13:18:41 +0000
Message-ID: <137647.c918182054@nixpkgs.nixlore.dev>
In-Reply-To: <137647@nixpkgs.nixlore.dev>
References: <137647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137647#issuecomment-918182054
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please fix the CI build issue:

```
hash mismatch in fixed-output derivation '/nix/store/4bbhd2j44y7361wbv8wwn871ggxw6rvm-electrs-0.8.11-vendor.tar.gz':
  wanted: sha256:1cg64aj5gmkl7ddqhycdflmgk8k0kyasxgyayfdglg1wrm4k96z5
  got:    sha256:0yl50ryxidbs9wkabz919mgbmsgsqjp1bjw792l1lkgncq8z9r5b
```
