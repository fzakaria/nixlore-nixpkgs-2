From: "rehno-lindeque" <rehno-lindeque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch-bin: 1.10.0 -> 1.11.0
Date: Tue, 22 Mar 2022 14:11:47 +0000
Message-ID: <164712.c1075233602@nixpkgs.nixlore.dev>
In-Reply-To: <164712@nixpkgs.nixlore.dev>
References: <164712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164712#issuecomment-1075233602
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is getting close now (suspect it's mostly just dotting i's and crossing t's from here)

I tested with 
```
nix build --impure --expr '(import ./. { config = { allowUnfree = true; useCuda = true; useCudnn = true; }; }).python39.pkgs.pytorch-bin'
```

EDIT: I forgot about torchvision-bin and torchaudio-bin - I'll take a look at that now
