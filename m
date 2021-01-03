From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdal is broken because optional dependency hdf4 is broken
Date: Sun, 03 Jan 2021 19:57:48 +0000
Message-ID: <108340.c753668316@nixpkgs.nixlore.dev>
In-Reply-To: <108340@nixpkgs.nixlore.dev>
References: <108340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108340#issuecomment-753668316
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thx for the notification! It seems this problem is specific to [aarch64](https://hydra.nixos.org/build/128509629). It still builds fine on 
[x86_64](https://hydra.nixos.org/job/nixpkgs/trunk/hdf4.x86_64-linux). I'll try to have a look. If we cannot make hdf4 build on ARM again, we can disable hdf4 support for gdal on aarch64.
