From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/customisation: callPackageWith should abort with errors
Date: Sat, 25 Mar 2023 16:30:30 +0000
Message-ID: <222963.c1483864054@nixpkgs.nixlore.dev>
In-Reply-To: <222963@nixpkgs.nixlore.dev>
References: <222963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222963#issuecomment-1483864054
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package needs `darwin.apple_sdk_11_0.clang14Stdenv`. That’s what `clang14Stdenv` is referencing since the package is called with `darwin.apple_sdk_11_0.callPackage`.

(The is important for `x86_64-darwin`.)
