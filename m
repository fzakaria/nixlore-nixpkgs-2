From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix on Ubuntu: Rust uses wrong GLIBC.
Date: Tue, 25 Jan 2022 20:32:44 +0000
Message-ID: <156739.c1021583663@nixpkgs.nixlore.dev>
In-Reply-To: <156739@nixpkgs.nixlore.dev>
References: <156739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156739#issuecomment-1021583663
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How did you install rust ? Are you running in nix-shell ? All compilation-related tasks should be performed inside nix-shell. https://nixos.wiki/wiki/FAQ/I_installed_a_library_but_my_compiler_is_not_finding_it._Why%3F
Do you also have a system-wide rust and cargo installation ? do you have a manually installed rustup ? 
What is the content of the `LD_LIBRARY_PATH` and `LD_PRELOAD` environment variables ?
