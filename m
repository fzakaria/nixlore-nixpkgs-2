From: "saikatdas0790" <saikatdas0790@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bottles: Doesn't complete setup when installed
Date: Sat, 19 Aug 2023 11:55:07 +0000
Message-ID: <250159.c1684927017@nixpkgs.nixlore.dev>
In-Reply-To: <250159@nixpkgs.nixlore.dev>
References: <250159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250159#issuecomment-1684927017
X-GitHub-Login: saikatdas0790
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSamus This happens on a fresh install of NixOS that is using the `unstable` channel

I used to be able to make the problem go away by installing `bottles-unwrapped` package, initializing bottles and landing on the "Bottles" tab, uninstalling `bottles-unwrapped` and then installing the normal `bottles` package.

I think the normal `bottles` package is unable to install/locate the underlying `dxvk`, `vkd3d`, etc.

Also, I can see that `$XDG_DATA_HOME` is not set for me. Any other ideas?

![image](https://github.com/NixOS/nixpkgs/assets/7412443/3328b2b0-51b5-43c0-9184-2712a43334f9)
