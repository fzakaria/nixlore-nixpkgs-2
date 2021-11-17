From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `cargo-watch` build failure on aarch64-darwin
Date: Wed, 17 Nov 2021 07:25:54 +0000
Message-ID: <146349.c971307951@nixpkgs.nixlore.dev>
In-Reply-To: <146349@nixpkgs.nixlore.dev>
References: <146349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146349#issuecomment-971307951
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/b45b1d643907e5a323d712cddab49f1988b0f97f/pkgs/development/tools/rust/cargo-watch/default.nix#L16
`Foundation` is already in `buildInputs`. I just tried adding `CoreFoundation` as well but that didn't seem to make any difference.
