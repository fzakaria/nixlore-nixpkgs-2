From: "accelbread" <accelbread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tpm2-tools: tss2_provision tries to write to /nix/store/
Date: Sun, 21 May 2023 20:49:54 +0000
Message-ID: <192771.c1556288852@nixpkgs.nixlore.dev>
In-Reply-To: <192771@nixpkgs.nixlore.dev>
References: <192771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192771#issuecomment-1556288852
X-GitHub-Login: accelbread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a nixos module to apply the workaround here: https://github.com/accelbread/config-flake/blob/7d23c5b9ecb560ebb10b6df3f2006db224a704a6/nix/nixosModules/tpm2-tss-fapi.nix
