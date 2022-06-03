From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages_zen.kernel: fails to build since update to 5.18.0-zen1
Date: Fri, 03 Jun 2022 05:36:29 +0000
Message-ID: <175879.c1145601860@nixpkgs.nixlore.dev>
In-Reply-To: <175879@nixpkgs.nixlore.dev>
References: <175879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175879#issuecomment-1145601860
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say setting `WERROR = no;` for zen kernel is perfectly fine. Should be a matter of adding it to https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/kernel/linux-zen.nix#L27. Do you want to give it a try and propose a PR? AFAIU you already run that kernel version and have a chance to validate it if still boots.

You could also add a TODO to remove it once staging is merged.
