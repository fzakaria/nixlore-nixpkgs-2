From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build container with init script
Date: Thu, 20 Jan 2022 10:25:31 +0000
Message-ID: <155839.c1017327629@nixpkgs.nixlore.dev>
In-Reply-To: <155839@nixpkgs.nixlore.dev>
References: <155839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155839#issuecomment-1017327629
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe this should be `mkDefault`?

https://github.com/NixOS/nixpkgs/blob/3cbb02087b4c2dfc3be664d7152cec51765e53ef/nixos/modules/virtualisation/container-config.nix#L21
