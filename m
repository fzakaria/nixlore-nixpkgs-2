From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09, regression] LUKS2 password not accepted on boot
Date: Tue, 03 Nov 2020 21:46:42 +0000
Message-ID: <102665.c721391032@nixpkgs.nixlore.dev>
In-Reply-To: <102665@nixpkgs.nixlore.dev>
References: <102665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102665#issuecomment-721391032
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you set `boot.initrd.luks.cryptoModules` manually? If so try not setting it
