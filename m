From: "firestack" <firestack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: fix PATH for mount script
Date: Sun, 05 Jun 2022 13:36:28 +0000
Message-ID: <175548.c1146806040@nixpkgs.nixlore.dev>
In-Reply-To: <175548@nixpkgs.nixlore.dev>
References: <175548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175548#issuecomment-1146806040
X-GitHub-Login: firestack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Slabity Have you tested if this works with the [nixpkgs bcachefs NixOS module](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/tasks/filesystems/bcachefs.nix#L55-L57) / `initrd` as is?

essentially, is there anything that needs to be added `boot.initrd.extraUtilsCommands` to make sure booting from `bcachefs` works?
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/tasks/filesystems/bcachefs.nix#L55-L57
