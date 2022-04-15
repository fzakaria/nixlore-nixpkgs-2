From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-stage-1: Pass more vars to the builder
Date: Fri, 15 Apr 2022 19:19:10 +0000
Message-ID: <168814.c1100304300@nixpkgs.nixlore.dev>
In-Reply-To: <168814@nixpkgs.nixlore.dev>
References: <168814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168814#issuecomment-1100304300
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you add some more info in the commit messages? Why do we now need BLK_DEV_INITRD and TMPFS in the kernel config? And for https://github.com/NixOS/nixpkgs/pull/168814/commits/561b8cb56019b98005acd78afb3988e37f05a87c, that this `prepend` option is used to add prepend microcode updates in front of the initrd…
