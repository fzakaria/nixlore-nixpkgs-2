From: "nickfraser" <nickfraser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poly2tri-c: updated github repo source location to another mirror
Date: Mon, 18 Jan 2021 19:48:43 +0000
Message-ID: <109812.c762441930@nixpkgs.nixlore.dev>
In-Reply-To: <109812@nixpkgs.nixlore.dev>
References: <109812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109812#issuecomment-762441930
X-GitHub-Login: nickfraser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000, I did not, but it does build. I assumed it would fail if the hash didn't match the one provided. How do I calculate the hash? I tried the following:
```
$ wget https://github.com/Mattey40/poly2tri-c/archive/p2tc-0.1.0.tar.gz
$ sha256sum p2tc-0.1.0.tar.gz
ecbc8918b0784624e634bb407d67a14599c21235ad87786ee6a4735d0c015078  p2tc-0.1.0.tar.gz
```

which is different from the hash provided in `default.nix`, which had: `sha256 = "158vm3wqfxs22b74kqc4prlvjny38qqm3kz5wrgasmx0qciwh0g8";`. Am I calculating it correctly? Should I try different mirrors to see if I can find one with a matching hash?
