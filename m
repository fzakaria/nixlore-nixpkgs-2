From: "msfjarvis" <msfjarvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [staging] firefox fails to build (seemingly after rust-1.56 update)
Date: Wed, 10 Nov 2021 03:47:19 +0000
Message-ID: <144670.c964759468@nixpkgs.nixlore.dev>
In-Reply-To: <144670@nixpkgs.nixlore.dev>
References: <144670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144670#issuecomment-964759468
X-GitHub-Login: msfjarvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rust 1.56.0 also stabilises the 2021 edition which more and more crates are starting to depend on, and being on 1.55 blocks updates for those packages. One example of that is [starship](https://github.com/NixOS/nixpkgs/blob/05abd836d291cadd93d18fdb03898e26f1df7a77/pkgs/tools/misc/starship/default.nix), which uses the 2021 edition in [v1.0.0](https://github.com/starship/starship/releases/tag/v1.0.0).
