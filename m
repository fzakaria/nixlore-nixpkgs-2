From: "serpent213" <serpent213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 22.11 GUI install on Pinebook Pro fails due to read-only efivarfs / bootctl SIGSEGV
Date: Thu, 31 Aug 2023 06:27:50 +0000
Message-ID: <219330.c1700438262@nixpkgs.nixlore.dev>
In-Reply-To: <219330@nixpkgs.nixlore.dev>
References: <219330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219330#issuecomment-1700438262
X-GitHub-Login: serpent213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but it is stuck in a boot loop:
> 
> ```
>     EFI Default Loader
> [long line of garbled, repeating glyphs]
>         Boot in 10 s.
> ```

My PBP is stuck in the same spot. Anyone found a solution?

Edit: Got a little bit further by adding `pine64/pinebook-pro` from the [`nixos-hardware`](https://github.com/NixOS/nixos-hardware) channel. Now it apparently loads the kernel but then crashes when starting it.

Some screenshots:

![IMG_2903](https://github.com/NixOS/nixpkgs/assets/106662/6e924d42-75a5-4b75-995f-ea326f3f73ff)
![IMG_2904](https://github.com/NixOS/nixpkgs/assets/106662/2079192a-27e6-498a-8b71-2715e1db19da)
![IMG_2906](https://github.com/NixOS/nixpkgs/assets/106662/a622bc9b-803a-4ae1-b90d-83593fab3d12)

Booting from internal NVMe.
