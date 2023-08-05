From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mbedtls: 3.4.0 -> 3.4.1, mbedtls_2: 2.28.3 -> 2.28.4
Date: Sat, 05 Aug 2023 23:45:03 +0000
Message-ID: <247072.c1666642732@nixpkgs.nixlore.dev>
In-Reply-To: <247072@nixpkgs.nixlore.dev>
References: <247072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247072#issuecomment-1666642732
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other than that no other new failures for me, macos 10.15 & nixos x86_64.

`pkgsCross.aarch64-multiplatform`, `pkgsMusl` & `pkgsStatic` variants all build both packages.

Would be nice to get the tests enabled for this. Simply adding `doCheck = true` seems to get us much of the way there with only "PSA"-related tests failing - whatever that is.
