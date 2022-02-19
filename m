From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix on Ubuntu: Rust uses wrong GLIBC.
Date: Sat, 19 Feb 2022 14:23:53 +0000
Message-ID: <156739.c1046028453@nixpkgs.nixlore.dev>
In-Reply-To: <156739@nixpkgs.nixlore.dev>
References: <156739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156739#issuecomment-1046028453
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what is /home/yk/rust-artifacts/debug/deps/libproc_macro_error_attr-c47f23f2c689374f.so ? It's not the cache of cargo as that would be a hidden directory, nor the `target` directory of a cargo project.

Also can you try cargo clean?
