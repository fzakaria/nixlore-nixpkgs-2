From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.initrd.systemd: make TPM2 modules optional
Date: Mon, 14 Aug 2023 07:35:22 +0000
Message-ID: <207969.c1676824004@nixpkgs.nixlore.dev>
In-Reply-To: <207969@nixpkgs.nixlore.dev>
References: <207969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207969#issuecomment-1676824004
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd like to see this also exclude the TPM libraries, because they add a considerable amount of size to the initrd:
> 
> https://github.com/NixOS/nixpkgs/blob/73a8ca16748f510cfc5be5f66f12332b8b56f187/nixos/modules/system/boot/systemd/initrd.nix#L424-L427
> 
> FIDO2 is fine though, since it barely affects the size at all.
> 
> See this test I ran: https://gist.github.com/ElvishJerricco/ca36d26fd30b78b211aea10604b9885e#file-results-txt

Thanks, updated!
