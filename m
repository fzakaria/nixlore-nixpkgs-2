From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libraries missing from playonlinux's WINE
Date: Tue, 28 Mar 2023 13:36:13 +0000
Message-ID: <219126.c1486903157@nixpkgs.nixlore.dev>
In-Reply-To: <219126@nixpkgs.nixlore.dev>
References: <219126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219126#issuecomment-1486903157
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check if the latest plaayonlinux update did fix it. Run `NIXPKGS_ALLOW_UNFREE=1 nix --experimental-features "nix-command flakes" run --impure nixpkgs#playonlinux` and check if you can install it. I cannot check it myself as I do not have brought it.
