From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: no linuxKernel.packages.linux_latest
Date: Thu, 12 Oct 2023 09:06:08 +0000
Message-ID: <260636.c1759222416@nixpkgs.nixlore.dev>
In-Reply-To: <260636@nixpkgs.nixlore.dev>
References: <260636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260636#issuecomment-1759222416
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And I realised I didn't read your actual question - but `linuxPackages_latest` exists and [refers to `linuxKernel.packageAliases.linux_latest`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L28094) which is likely what you wanted to look for
