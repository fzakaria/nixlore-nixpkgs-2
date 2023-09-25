From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mold: wrap so it can find system libraries
Date: Mon, 25 Sep 2023 00:15:56 +0000
Message-ID: <257158.c1732713258@nixpkgs.nixlore.dev>
In-Reply-To: <257158@nixpkgs.nixlore.dev>
References: <257158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257158#issuecomment-1732713258
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I added `useMoldLinker` `stdenv` adapter to use mold [299a7bd](https://github.com/NixOS/nixpkgs/commit/299a7bd35e552fe6e444096658d7e9ebafb038af)

I'm not very versed with `stdenv`. I don't think it's very helpful for e.g. Rust users, that will just change the linker in `.cargo/config.toml` and expect it to work, just like on other Linuxes. Is there something I'm missing here?
