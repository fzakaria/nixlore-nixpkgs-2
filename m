From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Disable GRUB by default
Date: Sun, 01 May 2022 16:07:45 +0000
Message-ID: <171149.c1114274547@nixpkgs.nixlore.dev>
In-Reply-To: <171149@nixpkgs.nixlore.dev>
References: <171149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171149#issuecomment-1114274547
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't that part of why we have `nixos-generate-config` [1](https://github.com/NixOS/nixpkgs/blob/ef83e099b45a75a5aa75f1306d040cca8c9cf2fb/nixos/modules/installer/tools/nixos-generate-config.pl#L639) as well as just `boot.loader.grub.enable = true;` in the .nix of whatever system image they might want to make?

But not the case for human written configurations, if we are to change this default behavior, we would have to at least guard it behind a stateVersion.
