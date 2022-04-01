From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fix `pytorchWithCuda`, fix `cupy`, upgrade `cudnn`
Date: Fri, 01 Apr 2022 19:09:54 +0000
Message-ID: <166784.c1086239606@nixpkgs.nixlore.dev>
In-Reply-To: <166784@nixpkgs.nixlore.dev>
References: <166784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166784#issuecomment-1086239606
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Breaks torchvision:

Weird it works for me:
```
❯ nix-build --max-jobs 64 -A python3Packages.torchvision     
...
copying path '/nix/store/hrwag76jyxf72fc5rk74vnqw0pl8drbf-python3.9-torchvision-0.11.3' from 'https://cache.nixos.org'...
/nix/store/hrwag76jyxf72fc5rk74vnqw0pl8drbf-python3.9-torchvision-0.11.3
```
Perhaps we're doing something slightly differently? I'm building directly off of this branch (as opposed to grafting onto latest master)

Are you using any overlays?
