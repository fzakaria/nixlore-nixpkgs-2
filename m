From: "peterwilli" <peterwilli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptomator: 1.5.15 -> 1.6.7
Date: Sat, 19 Mar 2022 11:42:15 +0000
Message-ID: <160628.c1072994603@nixpkgs.nixlore.dev>
In-Reply-To: <160628@nixpkgs.nixlore.dev>
References: <160628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160628#issuecomment-1072994603
X-GitHub-Login: peterwilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @bachp 

I tried your PR, but during build it keeps spitting out the following error over and over again in a loop:
![image](https://user-images.githubusercontent.com/1212814/159119651-58083970-81e7-41bc-99c4-fbe2fa0cf381.png)

Do you have the same issue? In my PR, I fixed it with this: https://github.com/NixOS/nixpkgs/pull/150402/files#diff-a31db4c783608e1de3f54a95ba3726d10fe8c6351ada3c129ca8f7ac95ef0c1dR33

Since you don't have this fix, I start to wonder, is this an issue solely on my end? I can't imagine being a fully functional OS.

My nix-info:

```
system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 2.3.16, channels(root): "nixos-21.11.336538.64fc73bd74f, nixos-unstable-22.05pre360796.73ad5f9e147", nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixos
```
