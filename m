From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flexget: 3.3.8 -> 3.3.9
Date: Sun, 08 May 2022 08:20:06 +0000
Message-ID: <172015.c1120373122@nixpkgs.nixlore.dev>
In-Reply-To: <172015@nixpkgs.nixlore.dev>
References: <172015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172015#issuecomment-1120373122
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm no, I can't reproduce the mismatch.  For reference, Hydra's log from x86_64-darwin:
```
hash mismatch in fixed-output derivation '/nix/store/9d9dqg975w1wdsmb3lq6mvqjfl2dc70d-source':
  wanted: sha256:1i6a771bp72cyi4bwzzd72p6p79rj81wibnfm7zhi4jd3pc7dmfv
  got:    sha256:088cr01f4dhh451iyaiwrnnbapm4abdhs1vjy0pcnsc4y1g5v2rf
```
