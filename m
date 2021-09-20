From: "pseudocubic" <pseudocubic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't install vscode
Date: Mon, 20 Sep 2021 19:08:18 +0000
Message-ID: <138729.c923201400@nixpkgs.nixlore.dev>
In-Reply-To: <138729@nixpkgs.nixlore.dev>
References: <138729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138729#issuecomment-923201400
X-GitHub-Login: pseudocubic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I set my channel back to before ecf4ca4c2363373009f875732c832fe8d00f16b0 I am able to successfully install vscode:

`NIXPKGS_ALLOW_UNFREE=1 NIX_PATH='nixpkgs=https://github.com/NixOS/nixpkgs/archive/268c8d77ca7302dd8c72370532e5158a0a3e4a2e.tar.gz' nix-shell -p vscode`
