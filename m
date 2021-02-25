From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Expose kernel version in toplevel
Date: Thu, 25 Feb 2021 12:24:44 +0000
Message-ID: <114351.c785858036@nixpkgs.nixlore.dev>
In-Reply-To: <114351@nixpkgs.nixlore.dev>
References: <114351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114351#issuecomment-785858036
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Also install-grub appears to conflate the nixos version and the kernel version somehow?

So in particular the perl code will not care about the `modules` directory unless `nixos-version` is not set, which it always is since https://github.com/NixOS/nixpkgs/commit/e3879fe365e539004942870b0757169cf757600f (Apr 2012)
