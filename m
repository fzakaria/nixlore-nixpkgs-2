From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Plasma 5.26.0, KDE Frameworks 5.99
Date: Tue, 11 Oct 2022 15:24:31 +0000
Message-ID: <191357.c1274877698@nixpkgs.nixlore.dev>
In-Reply-To: <191357@nixpkgs.nixlore.dev>
References: <191357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191357#issuecomment-1274877698
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I thought we used the same GCC on both already. Maybe it's possible to use `gcc11Stdenv` somehow? Just plucking `stdenv = pkgs.gcc11Stdenv;` into `qt5-packages.nix` fails with `undefined reference to '__aarch64_ldadd4_acq_rel'` in a bunch of packages...
