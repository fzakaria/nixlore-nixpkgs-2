From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chrome/chromium doesn't launch correctly and breaks other running programs
Date: Mon, 07 Mar 2022 16:17:58 +0000
Message-ID: <162499.c1060868580@nixpkgs.nixlore.dev>
In-Reply-To: <162499@nixpkgs.nixlore.dev>
References: <162499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162499#issuecomment-1060868580
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@06kellyjac do you also use `nixos-hardware.nixosModules.common-cpu-intel`?

This might be the cause: https://github.com/NixOS/nixos-hardware/commit/1da3ba110c8940146588c9adf52811e70f449eb1

`VDPAU_DRIVER=nvidia google-chrome-stable` works.
