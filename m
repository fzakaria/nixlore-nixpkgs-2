From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: fix systemd-boot-builder dowgrade to fail
Date: Thu, 02 Jun 2022 18:56:14 +0000
Message-ID: <172849.c1145205835@nixpkgs.nixlore.dev>
In-Reply-To: <172849@nixpkgs.nixlore.dev>
References: <172849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172849#issuecomment-1145205835
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't this and https://github.com/NixOS/nixpkgs/pull/175611 both get backported to NixOS 21.11 as well? I thought we had an additional month of support for 21.11.

I was unable to rollback from 22.05 back to 21.11, since the 21.11 branch doesn't include these changes.

(This is potentially a good example of why tying the bootloader entry generation to the NixOS generation is problematic, and that whatever program generates bootloader entries from NixOS bootspec definitions should be independently upgradable.) CC @grahamc
