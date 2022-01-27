From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix on Ubuntu: Rust uses wrong GLIBC.
Date: Thu, 27 Jan 2022 19:46:25 +0000
Message-ID: <156739.c1023579954@nixpkgs.nixlore.dev>
In-Reply-To: <156739@nixpkgs.nixlore.dev>
References: <156739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156739#issuecomment-1023579954
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How did you install rust? `nix-env`, `home-manager`, `nix-shell` ? Via `rustup` or by installing `cargo` directly ? Can you reproduce inside `nix-shell --pure -p cargo` ? Can you check that all elements of the toolchain come from the same source (nix or ubuntu): does `which cargo` and `which rustc` show consistent results ?
