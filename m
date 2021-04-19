From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxd: Add VMs support
Date: Mon, 19 Apr 2021 19:06:00 +0000
Message-ID: <105651.c822709992@nixpkgs.nixlore.dev>
In-Reply-To: <105651@nixpkgs.nixlore.dev>
References: <105651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105651#issuecomment-822709992
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, sorry for the long delay.
In #114194 gptfdisk and SeaBIOS are added as dependencies. But, they don't seem to be used in LXD. LXD 4.13 does not support any other BIOS than OVMF, as far as I can tell.
I solved the merge conflict. Should I also add a useQemu flag?
