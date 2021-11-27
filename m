From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild --install-bootloader does not reinstall the bootloader
Date: Sat, 27 Nov 2021 11:47:34 +0000
Message-ID: <144007.c980546067@nixpkgs.nixlore.dev>
In-Reply-To: <144007@nixpkgs.nixlore.dev>
References: <144007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144007#issuecomment-980546067
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar https://github.com/NixOS/nixpkgs/pull/144429/files is the associated pr. Both lines you're referencing are part of the change. it used to be ~`maybeSudo=(sudo --)` which cleared the env "unsetting" `NIXOS_INSTALL_BOOTLOADER`
