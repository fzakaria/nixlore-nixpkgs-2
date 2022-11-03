From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: extraFlags in nixos containers can't handle values with spaces
Date: Thu, 03 Nov 2022 02:02:54 +0000
Message-ID: <198857.c1301562556@nixpkgs.nixlore.dev>
In-Reply-To: <198857@nixpkgs.nixlore.dev>
References: <198857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198857#issuecomment-1301562556
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the problem..

https://github.com/NixOS/nixpkgs/blob/8c73cb0d741b8822ac9164f08df8186374a59b64/nixos/modules/virtualisation/nixos-containers.nix#L849-L851
