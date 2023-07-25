From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-unwrapped: fix cross
Date: Tue, 25 Jul 2023 22:04:45 +0000
Message-ID: <244252.c1650623858@nixpkgs.nixlore.dev>
In-Reply-To: <244252@nixpkgs.nixlore.dev>
References: <244252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244252#issuecomment-1650623858
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am a bit surprised neovim was not cross compiling before considering the popularity of the package. Is this ready ? if yes, I would try sthg like `nix-build -A pkgsCross.aarch64-android.neovim ` and merge
