From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild boot` not working in an `lxd` container
Date: Sun, 30 Apr 2023 09:55:17 +0000
Message-ID: <228764.c1528984361@nixpkgs.nixlore.dev>
In-Reply-To: <228764@nixpkgs.nixlore.dev>
References: <228764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228764#issuecomment-1528984361
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know a lot about lxc, but these unconditional commands look rather suspicious:

https://github.com/NixOS/nixpkgs/blob/5c9977a5240dcd8ba8684c325e8ba5f055dab0ef/nixos/modules/virtualisation/lxc-container.nix#L115-L116
