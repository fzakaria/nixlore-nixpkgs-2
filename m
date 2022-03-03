From: "poita66" <poita66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: Lemminx
Date: Thu, 03 Mar 2022 04:07:31 +0000
Message-ID: <100164.c1057644966@nixpkgs.nixlore.dev>
In-Reply-To: <100164@nixpkgs.nixlore.dev>
References: <100164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100164#issuecomment-1057644966
X-GitHub-Login: poita66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mausch I gave your PR a try, but it doesn't build for me. It errors with:
```
hash mismatch in fixed-output derivation '/nix/store/yypdg12d28ld02pyk2ixkskzjpmgiyhh-lemminx':
  wanted: sha256:1vm27p68mhwlkx9860z8ipamw3sbx1pxsmd6wjlb39iwany2djbb
  got:    sha256:181da3bmd1q5sxb703wq9cphssjbbdsw83m6gvhh6iij3rpn3kab
```

Maybe the tag got moved in that repo. Do you want to try updating the SHA? Maybe also update it to the latest version (0.19.1)? I'm happy to help with testing/tweaking too
