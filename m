From: "sylvorg" <sylvorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meson: build fails with python 3.12
Date: Sun, 09 Feb 2025 17:09:10 +0000
Message-ID: <253751.c2646411987@nixpkgs.nixlore.dev>
In-Reply-To: <253751@nixpkgs.nixlore.dev>
References: <253751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253751#issuecomment-2646411987
X-GitHub-Login: sylvorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently it was `/nix/store/3alx4nrhy7ss32i6fmfgj0hp96pfjvx6-python3-3.11.11/bin/python /build/source/meson.py --internal regenerate '/build/source/test cases/common/273 both libraries' .`, on `nixos-24.11` on WSL2. So it seems actually building packages with it is still causing problems...?

Additionally, this is on Meson version `1.6.0`, whereas this was apparently supposed to be fixed on versions greater than `1.3`:

https://github.com/libcsp/libcsp/pull/660#issue-2471957328
