From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvm_11: build from git
Date: Mon, 07 Jun 2021 09:57:15 +0000
Message-ID: <114828.c855788539@nixpkgs.nixlore.dev>
In-Reply-To: <114828@nixpkgs.nixlore.dev>
References: <114828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114828#issuecomment-855788539
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, aliases aren't built on Hydra and there doesn't seem to be an existing way to bypass that in `aliases.nix`:

https://github.com/NixOS/nixpkgs/blob/41387135ddb01d84049d1931292cacabbde54a34/pkgs/top-level/aliases.nix#L6-L18

This may or may not be desirable but in any case `llvmPackages_git` isn't useful yet and updates require quite some effort ATM: #125698 (and I lack motivation to deal with some of those issues).
