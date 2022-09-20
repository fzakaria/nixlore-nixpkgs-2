From: "arkivm" <arkivm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pysam supported platforms excludes macOS
Date: Tue, 20 Sep 2022 06:04:45 +0000
Message-ID: <191512.c1251880023@nixpkgs.nixlore.dev>
In-Reply-To: <191512@nixpkgs.nixlore.dev>
References: <191512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191512#issuecomment-1251880023
X-GitHub-Login: arkivm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

per https://github.com/NixOS/nixpkgs/pull/34532#issuecomment-363357113, `aarch64-linux` failed due to lack of `bcftools` on aarch64. But nothing is marked as broken in [bcftools](https://github.com/NixOS/nixpkgs/blob/nixos-22.05/pkgs/applications/science/biology/bcftools/default.nix#L38).
FWIW, I successfully built both `bcftools` and `pysam` on `aarch64-darwin`.
Any volunteers to test it on `aarch64-linux`?
