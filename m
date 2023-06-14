From: "permahorse" <permahorse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-boot: exit status 1 nixos-rebuild fails
Date: Wed, 14 Jun 2023 18:34:56 +0000
Message-ID: <223579.c1591792071@nixpkgs.nixlore.dev>
In-Reply-To: <223579@nixpkgs.nixlore.dev>
References: <223579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223579#issuecomment-1591792071
X-GitHub-Login: permahorse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cherry-picked systemd commits were merged to nixos-23.05  
but i still cannot `nixos-rebuild`, with or without `--install-bootloader` flag

the error message is exactly the same as in the first post, except instead of `"status"` it's either `"update"` or `"install"` (if run with `--install-bootloader`)

so I cannot update to 23.05 from 22.11

nixos-rebuilding from `nixos-22.11` branch works fine
