From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Wed, 30 Mar 2022 12:45:35 +0000
Message-ID: <161788.c1083095351@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1083095351
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos-customize-config feels too opinionated for me. I think it should try and stick to the standard configuration as much as possible (EFI instead of systemd-boot, default GNOME theme). Also, I feel like including workarounds for bugs is a bad idea, since people will have dead code in their configurations as soon as they're fixed without knowing about it.
