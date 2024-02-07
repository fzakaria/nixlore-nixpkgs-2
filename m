From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] ROCm packages
Date: Wed, 07 Feb 2024 23:28:44 +0000
Message-ID: <197885.c1933109918@nixpkgs.nixlore.dev>
In-Reply-To: <197885@nixpkgs.nixlore.dev>
References: <197885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197885#issuecomment-1933109918
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `export LD_LIBRARY_PATH=/nix/store/...-clr-5.7.1/lib` solution fixed the same [`torchWithRocm` problem](https://github.com/NixOS/nixpkgs/issues/197885#issuecomment-1774700469) for me, also with a 7900 XTX. I couldn't see how you got that path – it's returned by `nix build --print-out-paths nixpkgs#rocmPackages.clr`, right?
