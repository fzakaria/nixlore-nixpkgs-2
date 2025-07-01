From: "jacekkow" <jacekkow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrong NVM checksum for I219-V ethernet controller
Date: Tue, 01 Jul 2025 12:25:58 +0000
Message-ID: <202067.c3023801150@nixpkgs.nixlore.dev>
In-Reply-To: <202067@nixpkgs.nixlore.dev>
References: <202067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202067#issuecomment-3023801150
X-GitHub-Login: jacekkow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pca006132 - no, if the patch applies it should not matter.

Could you also check a value of `hw->mac.type` of your card (alternatively just paste the line for the Ethernet controller from the output of `lspci -nn`) and additionally dump the NVM (`ethtool -e DEVNAME` - this requires reverting to the working patch first)?
