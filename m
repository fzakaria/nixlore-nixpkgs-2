From: "FossPrime" <FossPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hibernation resume fails when Nixos upgraded from 20.09 to 22.05
Date: Mon, 28 Nov 2022 10:08:50 +0000
Message-ID: <184568.c1328824970@nixpkgs.nixlore.dev>
In-Reply-To: <184568@nixpkgs.nixlore.dev>
References: <184568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184568#issuecomment-1328824970
X-GitHub-Login: FossPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a similar issue with an Asus UX8402ZA (The Nvidia-free UX8402) on  22.11. Waking up to grub from sleep-death takes over a minute. It looks like a bricked laptop as the main OLED screen is pitch black.

A doc entry on troubleshooting NixOS hibernation / SuspendThenSleep would be greatly appreciated. As the Arch documentation doesn't work well for NixOS bootloader, kernel cmdline and Initram configuration.
