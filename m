From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Partially_revert_"pythonPackages.setuptools-rus?= =?utf-8?q?t:_cleanup,_add_python=E2=80=A6?=
Date: Thu, 04 Mar 2021 00:20:45 +0000
Message-ID: <115026.c790181383@nixpkgs.nixlore.dev>
In-Reply-To: <115026@nixpkgs.nixlore.dev>
References: <115026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115026#issuecomment-790181383
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Disabling checkPhase in setuptools-rust broke the build of some pandoc
> > dependencies.
> 
> How? The resulting output is identically.
> Also pandoc builds for me so I am not sure what error you are hunting.

So does this work for you:

```
nix build -f https://github.com/nixos/nixpkgs/archive/40115d4cf3259e1acd9edfd77fbab9db207ac62a.tar.gz pandoc
```

Because I tested it on multiple machines and it fails to build everywhere with the errors I described in https://github.com/NixOS/nixpkgs/pull/115009#issuecomment-790144360
