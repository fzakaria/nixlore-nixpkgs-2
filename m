From: "sebastian-zm" <sebastian-zm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kaleido
Date: Mon, 27 Oct 2025 07:30:02 +0000
Message-ID: <195960.c3449866986@nixpkgs.nixlore.dev>
In-Reply-To: <195960@nixpkgs.nixlore.dev>
References: <195960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195960#issuecomment-3449866986
X-GitHub-Login: sebastian-zm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Pandapip1 I appreciate kaleido in Nixpkgs, I just wanted to know, it is really necessary for it to depend on the sbcl compiler?
``` bash
> nix why-depends --derivation \                                    
  nixpkgs#python313Packages.kaleido \
  nixpkgs#sbcl
/nix/store/6h70qchffj5md446rcwvd69d2w730m5r-python3.13-kaleido-0.2.1.drv
└───/nix/store/1q3cm6pk2l1mnzbkl114q8b1vi6g6g7j-sbcl-cl-dejavu-20210124-git.drv
    └───/nix/store/qysckw0rkspmgg4r8hzj6rfymz2yn983-sbcl-2.5.7.drv
```
