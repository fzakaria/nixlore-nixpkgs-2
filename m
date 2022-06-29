From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cargo doesnt identify rust-toolchain.toml
Date: Wed, 29 Jun 2022 14:32:22 +0000
Message-ID: <179575.c1170060451@nixpkgs.nixlore.dev>
In-Reply-To: <179575@nixpkgs.nixlore.dev>
References: <179575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179575#issuecomment-1170060451
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`rust-toolchain.toml` shall be for `rustup` not `cargo`, for getting a rust toolchain corresponding to your toolchain file, https://github.com/oxalica/rust-overlay can be your best companion.
