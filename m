From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: broken "kernel.features" in linuxManualConfig
Date: Wed, 15 Feb 2023 21:42:57 +0000
Message-ID: <216529.c1432076589@nixpkgs.nixlore.dev>
In-Reply-To: <216529@nixpkgs.nixlore.dev>
References: <216529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216529#issuecomment-1432076589
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That argument is explicitly ignored. https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/kernel/manual-config.nix#L52

I'm not sure why.
