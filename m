From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: escape mount options
Date: Thu, 24 Nov 2022 02:38:33 +0000
Message-ID: <197254.c1325873523@nixpkgs.nixlore.dev>
In-Reply-To: <197254@nixpkgs.nixlore.dev>
References: <197254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197254#issuecomment-1325873523
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pupbrained, can you try separating these options out into multiple strings rather than as lists with one singular string each?

https://github.com/pupbrained/nix-config/blob/2500e475f5314d6c48f8e1b9ef49725f8004ebc2/sys/nix/hardware-configuration.nix#L23
