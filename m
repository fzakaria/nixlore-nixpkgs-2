From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A list of packages that grep for "python2"
Date: Tue, 07 Dec 2021 14:52:57 +0000
Message-ID: <148779.c987999261@nixpkgs.nixlore.dev>
In-Reply-To: <148779@nixpkgs.nixlore.dev>
References: <148779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148779#issuecomment-987999261
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've almost got `rocm-opencl-runtime` updated to the latest ROCm and removed the `python2` dependency. That work is over on [this branch](https://github.com/acowley/nixos-rocm/tree/4.5.x) if anyone can help verify that things are working. When CI is done on the overlay, and assuming I haven't noticed any deal breakers, I can open a PR to `nixpkgs`.
