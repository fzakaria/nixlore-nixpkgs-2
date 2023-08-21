From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Waydroid module needs ashmem
Date: Mon, 21 Aug 2023 04:33:53 +0000
Message-ID: <250302.c1685625974@nixpkgs.nixlore.dev>
In-Reply-To: <250302@nixpkgs.nixlore.dev>
References: <250302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250302#issuecomment-1685625974
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > But how do I change that when I can't even enable Waydroid in the first place?
> 
> Have you tried to create that file first and then try to enable that option maybe?

This is not how nix nor the module system works. Creating some random file on the filesystem does not influence evaluation, and has nothing to do with the assertions in https://github.com/NixOS/nixpkgs/blob/nixos-23.05/nixos/modules/virtualisation/waydroid.nix#L37. If you have another idea, fine, but let's drop this idea about enabling memfd via some random file in `/var/lib`.

The wiki is also full of nonsense, so let's not bring it into the discussion.
