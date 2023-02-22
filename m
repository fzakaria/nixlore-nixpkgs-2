From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `pkgsCross.aarch64-multiplatform.jdk11.override { enableGnome2 = false; }`
Date: Wed, 22 Feb 2023 15:34:54 +0000
Message-ID: <217703.c1440267274@nixpkgs.nixlore.dev>
In-Reply-To: <217703@nixpkgs.nixlore.dev>
References: <217703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217703#issuecomment-1440267274
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I had to guess why this is happening, the binary is probably gonna be named `autoconf-aarch64-unknown-linux-gnu` in cross-compile scenarios…
