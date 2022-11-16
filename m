From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/security/wrappers: simplifications and a fix for #98863
Date: Wed, 16 Nov 2022 18:53:35 +0000
Message-ID: <199599.c1317514714@nixpkgs.nixlore.dev>
In-Reply-To: <199599@nixpkgs.nixlore.dev>
References: <199599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199599#issuecomment-1317514714
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This would break container support (i.e. systemd-nspawn) on non-nixos systems.
> 
> So, does this mean NixOS has never required a kernel patch before? This is surprising to hear.

I am using it without patches for quite a while without any issues. Patches are only needed for stuff like modprobe, but this is not of concern for containers anyway. I would prefer if setuid/setgid binaries would continue to work. I think containers are important to adopt in environments / companies that do not want to fully commit to nixos yet.
