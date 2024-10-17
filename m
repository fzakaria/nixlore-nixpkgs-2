From: "BeatLink" <BeatLink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.network.wireguard options
Date: Thu, 17 Oct 2024 12:39:22 +0000
Message-ID: <141632.c2419433460@nixpkgs.nixlore.dev>
In-Reply-To: <141632@nixpkgs.nixlore.dev>
References: <141632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141632#issuecomment-2419433460
X-GitHub-Login: BeatLink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah i've encountered the same issues. What i ended up doing was performing all of my network configuration in initramfs and just keep the configuration when the OS is booted
