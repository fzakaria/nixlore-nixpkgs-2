From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: disable auditing if it's broken
Date: Mon, 24 Jul 2023 17:27:34 +0000
Message-ID: <230956.c1648314422@nixpkgs.nixlore.dev>
In-Reply-To: <230956@nixpkgs.nixlore.dev>
References: <230956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230956#issuecomment-1648314422
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like this has effectively disabled cargo-auditable for all packages, not sure if that was expected. At least on my system (which is x86_64), I can't seem to find audit info for any of the rust packages I have installed. Based on [this](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/rust/cargo-auditable.nix#L28) condition it should work, assuming the official nixpkgs builders are `x86_64-linux` like my local system.
