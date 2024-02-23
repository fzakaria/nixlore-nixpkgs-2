From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support more network interface types in systemd-initrd
Date: Fri, 23 Feb 2024 18:15:48 +0000
Message-ID: <251388.c1961784320@nixpkgs.nixlore.dev>
In-Reply-To: <251388@nixpkgs.nixlore.dev>
References: <251388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251388#issuecomment-1961784320
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS tests would be good to have for these. If someone makes a change to the initrd environment that affects these options (e.g. changing available kernel modules), it's not straightforward to manually test an initrd with bridging, tunneling, etc. There are test examples in https://github.com/NixOS/nixpkgs/pull/251290 that should help.
