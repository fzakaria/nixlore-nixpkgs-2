From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixUnstable: 2.4pre20210707_02dd6bb -> 2.4pre20210802_47e96bb
Date: Fri, 06 Aug 2021 17:38:53 +0000
Message-ID: <132739.c894413598@nixpkgs.nixlore.dev>
In-Reply-To: <132739@nixpkgs.nixlore.dev>
References: <132739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132739#issuecomment-894413598
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I took the liberty of attempting an update on hydra against this PR like so:
```diff
   {
     hydra-unstable = callPackage ./common.nix {
  -    version = "2021-05-03";
  +    version = "2021-07-29";
       src = fetchFromGitHub {
         owner = "NixOS";
         repo = "hydra";
  -      rev = "886e6f85e45a1f757e9b77d2a9e4539fbde29468";
  -      sha256 = "t7Qb57Xjc0Ou+VDGC1N5u9AmeODW6MVOwKSrYRJq5f0=";
  +      rev = "4e9455160270b9b933582501a47430690d66e5b4";
  +      sha256 = "sha256-Uj0N7fbypQtn8m26cdR2UYK1xTB1QMXZ0lfzz1y+Bgw=";
       };
       nix = nixUnstable;
```
Unfortunately this still failed with the attached log
[hydra.log](https://github.com/NixOS/nixpkgs/files/6947161/hydra.log)
