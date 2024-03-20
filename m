From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iotop: CONFIG_TASK_DELAY_ACCT not enabled in kernel
Date: Wed, 20 Mar 2024 09:24:42 +0000
Message-ID: <160361.c2009108010@nixpkgs.nixlore.dev>
In-Reply-To: <160361@nixpkgs.nixlore.dev>
References: <160361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160361#issuecomment-2009108010
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here is the fix I put in my configuration. Now I'm no longer getting the error. `boot.kernel.sysctl = { "kernel.task_delayacct" = 1; }`
> 
> Credit to @jian-lin


The delayacct flag should have an option to enable in the program config here

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/iotop.nix

I believe this would resolve the problem properly.
