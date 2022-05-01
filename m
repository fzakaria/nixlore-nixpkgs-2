From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Disable GRUB by default
Date: Sun, 01 May 2022 16:02:35 +0000
Message-ID: <171149.c1114272559@nixpkgs.nixlore.dev>
In-Reply-To: <171149@nixpkgs.nixlore.dev>
References: <171149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171149#issuecomment-1114272559
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't that part of why we have ``nixos-generate-config`` [1](https://github.com/NixOS/nixpkgs/blob/ef83e099b45a75a5aa75f1306d040cca8c9cf2fb/nixos/modules/installer/tools/nixos-generate-config.pl#L639) as well as just ``boot.loader.grub.enable = true;`` in the .nix of whatever system image they might want to make?
