From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gfold: 3.0.0 -> 4.0.0
Date: Fri, 13 May 2022 21:49:45 +0000
Message-ID: <172368.c1126533545@nixpkgs.nixlore.dev>
In-Reply-To: <172368@nixpkgs.nixlore.dev>
References: <172368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172368#issuecomment-1126533545
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If possible a [nixos.org/manual/nixpkgs/unstable/#tester-testVersion](https://nixos.org/manual/nixpkgs/unstable/#tester-testVersion) would be nice.
> 
> @Artturin thanks for the suggestion, I hadn't seen these before! I attempted to incorporate it in ~[29d7c4f](https://github.com/NixOS/nixpkgs/commit/29d7c4f5047951ce4cdec91521400330084a7766)~ [ee539d3](https://github.com/NixOS/nixpkgs/commit/ee539d331d718ab5def00fc5a1888a7f6777bc78).
> 
> I tried the following with a fake value to see it fail. Is there a technique to run said test other than this?
> 
> ```shell
> nix -vL build .#gfold.passthru.tests.version
> ```

https://nixos.org/manual/nixpkgs/stable/#special-variables
you can just do `gfold.tests.version`

currently there's a rfc to improve testing https://github.com/NixOS/rfcs/pull/119
