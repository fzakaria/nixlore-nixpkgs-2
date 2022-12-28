From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: HIP: can't use GPU with official Tensorflow or PyTorch ROCM containers with Ryzen 5600G
Date: Wed, 28 Dec 2022 12:07:37 +0000
Message-ID: <207109.c1366603844@nixpkgs.nixlore.dev>
In-Reply-To: <207109@nixpkgs.nixlore.dev>
References: <207109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207109#issuecomment-1366603844
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm afraid I'm not able to give much insight about this myself, as I don't have CUDA/ROCm capable GPU (...unless Steam Deck APU?).
> 
> Well, isn't the steam deck gpu basically an RDNA2 GPU? That should work.
> 
> @Madouura what's your hardware and where you define the GPU stuff in your config? I may have done mistakes in my config. But yeah, it's based on that staging commit.

Hopefully this should be enough. One is 6900XT, other is 6800.
![Screenshot from 2022-12-28 06-05-40](https://user-images.githubusercontent.com/93990818/209809690-08575d32-d62e-4907-87b1-a6e305991668.png)
These should be relevant:
- https://github.com/Madouura/nixos-config/blob/e8654cdeee181d768998bd6afc307ad37a7d8065/hosts/machines/ura/default.nix
- https://github.com/Madouura/nixos-config/blob/0e4236c18a468abd300b3df5c2657dba6f763ec0/hosts/machines/ura/modules/system/hardware.nix
