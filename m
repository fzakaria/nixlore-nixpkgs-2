From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix broken seafile
Date: Wed, 20 Jul 2022 16:50:08 +0000
Message-ID: <178873.c1190518324@nixpkgs.nixlore.dev>
In-Reply-To: <178873@nixpkgs.nixlore.dev>
References: <178873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178873#issuecomment-1190518324
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it works fine for ofborg but I get a different storepath:
/nix/store/xr6hyiak1jgrc8bzriivk84nd02xk54q-vm-test-run-seafile.drv for ofborg
/nix/store/sl7b3d4jyg6vvhd9jkyfp81h0gq0bxym-vm-test-run-seafile.drv for me

If you also have a different drv from me, you can compare your drv to mine locally:
* download and untar https://blitiri.xlumurb.eu/~/temp.tar.bz2
* nix copy --derivation /nix/store/sl7b3d4jyg6vvhd9jkyfp81h0gq0bxym-vm-test-run-seafile.drv --from /tmp/temp
* nix-diff /nix/store/sl7b3d4jyg6vvhd9jkyfp81h0gq0bxym-vm-test-run-seafile.drv $your_drv
