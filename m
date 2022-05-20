From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 20.03 -> 20.09 regression: unable to deploy new (20.09) configuration due to initrd secrets of previous (20.03) configuration
Date: Fri, 20 May 2022 03:58:15 +0000
Message-ID: <101462.c1132432097@nixpkgs.nixlore.dev>
In-Reply-To: <101462@nixpkgs.nixlore.dev>
References: <101462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101462#issuecomment-1132432097
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also suffering from this bug. I followed the Remote LUKS Unlocking tutorial and ended up with this.

    cp: cannot stat '/etc/secrets/initrd/ssh_host_rsa_key': No such file or directory

I have since entirely removed all nix configuration code related to the tutorial, and the problem persists. Even `nix-rebuild switch --rollback` does not fix the issue.

https://nixos.wiki/wiki/Remote_LUKS_Unlocking
