From: "ixnij" <ixnij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: remove aarch64-darwin in broken
Date: Thu, 09 Dec 2021 13:47:40 +0000
Message-ID: <149853.c989867968@nixpkgs.nixlore.dev>
In-Reply-To: <149853@nixpkgs.nixlore.dev>
References: <149853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149853#issuecomment-989867968
X-GitHub-Login: ixnij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's strange... I can install it via `cargo install atuin` too, but not `cargo build` or `nix-shell --pure -p atuin`.

The failure of `nix-shell --pure -p atuin` same as `nix-shell -p atuin`.
