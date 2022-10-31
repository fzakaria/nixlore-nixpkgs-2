From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grpc fails to cross build on armv7
Date: Mon, 31 Oct 2022 16:12:53 +0000
Message-ID: <198699.c1297330789@nixpkgs.nixlore.dev>
In-Reply-To: <198699@nixpkgs.nixlore.dev>
References: <198699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198699#issuecomment-1297330789
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The x86_64-linux -> aarch64-linux cross build works for me on master @ d40fea9aeb8.

 `nix-build -A pkgsCross.aarch64-multiplatform.grpc`.

x86_64-linux -> armv7l-hf-multiplatform fails for me as well.
