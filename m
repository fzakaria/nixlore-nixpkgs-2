From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [darwin] rustPlatform.buildRustPackage: do not add libiconv to buildInputs
Date: Sat, 08 May 2021 19:11:18 +0000
Message-ID: <122231.c835477238@nixpkgs.nixlore.dev>
In-Reply-To: <122231@nixpkgs.nixlore.dev>
References: <122231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122231#issuecomment-835477238
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libiconv` needs to be reintroduced to `pkgs/development/compilers/rust/cargo.nix` again, because https://github.com/NixOS/nixpkgs/pull/122110/commits/252bf94a74adcc076b0c07550c1a41171709edc1 removed it
