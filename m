From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/initrd-network-ssh: fix with real initrd secrets implementation
Date: Sun, 28 Jun 2020 23:41:30 +0000
Message-ID: <91744.c650838387@nixpkgs.nixlore.dev>
In-Reply-To: <91744@nixpkgs.nixlore.dev>
References: <91744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91744#issuecomment-650838387
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for taking care of this :)
Would it make sense to change the [type of hostKeys](https://github.com/NixOS/nixpkgs/blob/920f5320797c03cd131c28a3ab6036fff287d4b3/nixos/modules/system/boot/initrd-ssh.nix#L44) to `types.str` then, as `boot.initrd.secrets` expects strings in the end?
