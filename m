From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tests: assert a machine cannot boot
Date: Fri, 02 Sep 2022 15:06:48 +0000
Message-ID: <187920.c1235612394@nixpkgs.nixlore.dev>
In-Reply-To: <187920@nixpkgs.nixlore.dev>
References: <187920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187920#issuecomment-1235612394
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `ovmfvartool`, we have a solution forward for `machine.set_efi_variable` offline and for online, we can use EFI APIs I assume.
