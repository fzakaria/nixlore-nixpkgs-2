From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.torch: 1.13.1 -> 2.0.0
Date: Mon, 03 Apr 2023 17:55:17 +0000
Message-ID: <222273.c1494740644@nixpkgs.nixlore.dev>
In-Reply-To: <222273@nixpkgs.nixlore.dev>
References: <222273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222273#issuecomment-1494740644
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey-hey! I ended up inlining the comments as @SuperSandro2000 suggested, just so we don't have an unresolved discussion hanging around. I hope the next time I edit `preConfigure` I remove most of it anyway.

I don't think the last commit broke anything:

```console
❯ nix-build with-my-cuda.nix -A python3Packages.openai-triton
/nix/store/6rcmsyahaa11kr82fbax77g4s8vg0mf3-python3.10-triton-2.0.0
❯ nix-build with-my-cuda.nix -A python3Packages.torchWithRocm
...
Check whether the following modules can be imported: torch
/nix/store/nc42k9167rqpn09h6j1ad6rgxsyinp22-python3.10-torch-2.0.0
```


Are we ready to merge?
