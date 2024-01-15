From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pcscd: suggest yubikey-personalization, fix restartTriggers
Date: Mon, 15 Jan 2024 00:11:02 +0000
Message-ID: <238474.c1891123504@nixpkgs.nixlore.dev>
In-Reply-To: <238474@nixpkgs.nixlore.dev>
References: <238474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238474#issuecomment-1891123504
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that what he meant is achieved by:
> 
> `services.udev.packages = [pkgs.yubikey-personalization];`
> 
> which produces the desired effect (as documented in the [wiki](https://nixos.wiki/wiki/Yubikey).

Indeed! How come I missed that.
