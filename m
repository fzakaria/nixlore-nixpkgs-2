From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installation Iso dropping into grub prompt on boot
Date: Mon, 17 May 2021 15:43:23 +0000
Message-ID: <123376.c842430168@nixpkgs.nixlore.dev>
In-Reply-To: <123376@nixpkgs.nixlore.dev>
References: <123376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123376#issuecomment-842430168
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you just care about booting, I recently successfully installed my AMD P14s using a custom 20.09 ISO with `boot.kernelPackages = pkgs.linuxPackages_5_10;`.
