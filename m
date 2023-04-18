From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crystal: 1.7 -> 1.8
Date: Tue, 18 Apr 2023 20:43:52 +0000
Message-ID: <226371.c1513772066@nixpkgs.nixlore.dev>
In-Reply-To: <226371@nixpkgs.nixlore.dev>
References: <226371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226371#issuecomment-1513772066
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GeopJr You may want to

- remove `pcre` from `pkgs/development/compilers/crystal/default.nix`, then,
- add `pcre2` to `buildInputs` in `pkgs/development/compilers/crystal/build-package.nix`.
