From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nxpmicro-mfgtools: init at 1.3.191
Date: Sat, 27 Jun 2020 18:01:15 +0000
Message-ID: <91634.c650592844@nixpkgs.nixlore.dev>
In-Reply-To: <91634@nixpkgs.nixlore.dev>
References: <91634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91634#issuecomment-650592844
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You didn't check "Tested using sandboxing". Are you sure you are not using sandboxing? It's enabled by default in NixOS.

You can check by running: `nix-shell -p nix-info --run "nix-info -m"`
