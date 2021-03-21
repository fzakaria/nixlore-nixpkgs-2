From: "InLaw" <InLaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add pname into python-modules/mxnet
Date: Sun, 21 Mar 2021 17:17:43 +0000
Message-ID: <117101.c803626350@nixpkgs.nixlore.dev>
In-Reply-To: <117101@nixpkgs.nixlore.dev>
References: <117101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117101#issuecomment-803626350
X-GitHub-Login: InLaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I cannot follow you at the moment.
`pkgs/development/python-modules/mxnet/default.nix` has no pname (but inherits the name directly from `pkgs.mxnet`)

How is it possible that  `pname + version gets converted` if pname is not explicitly defined in the package?
```
nixpkgs =  import <nixpkgs>  { }
nixpkgs.pkgs.python38.pkgs.mxnet.pname 
# error: attribute 'pname' missing, at (string):1:1
nixpkgs.pkgs.mxnet.pname
# "mxnet"
```
