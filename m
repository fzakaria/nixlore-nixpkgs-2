From: "LuisChDev" <LuisChDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xorg fails to start in newer NixOS (>= 21.05) on a machine with a broken display and an external screen
Date: Thu, 02 Sep 2021 16:46:04 +0000
Message-ID: <136138.c911872442@nixpkgs.nixlore.dev>
In-Reply-To: <136138@nixpkgs.nixlore.dev>
References: <136138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136138#issuecomment-911872442
X-GitHub-Login: LuisChDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I already tried something similar by simply replacing the contents of configuration.nix with those of the live cd installer. It first complained saying that no bootloader was specified, so I set systemd-boot just like in the basic configuration template, and then it failed when trying to go into stage 2 at boot. :(

I'll definitely have to take a closer look into this. That installer image must work somehow!
