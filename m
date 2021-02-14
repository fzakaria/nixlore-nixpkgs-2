From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building rust lib with wasm-pack is not reproducible
Date: Sun, 14 Feb 2021 15:48:44 +0000
Message-ID: <112535.c778796274@nixpkgs.nixlore.dev>
In-Reply-To: <112535@nixpkgs.nixlore.dev>
References: <112535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112535#issuecomment-778796274
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It also seems like rustc will override the linker for wasm, see #89426.
