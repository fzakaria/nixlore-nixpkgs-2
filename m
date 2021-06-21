From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [darwin] rustPlatform.buildRustPackage: do not add libiconv to buildInputs
Date: Mon, 21 Jun 2021 09:55:36 +0000
Message-ID: <122231.c864900655@nixpkgs.nixlore.dev>
In-Reply-To: <122231@nixpkgs.nixlore.dev>
References: <122231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122231#issuecomment-864900655
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `rustPackages` is currently broken on 21.05 because libiconv was removed. Can we please introduce it again?

Seems to be there in 21.05?

https://github.com/NixOS/nixpkgs/blob/6613a30c5e3ee59753181512b4bedd4121569925/pkgs/build-support/rust/default.nix#L122
