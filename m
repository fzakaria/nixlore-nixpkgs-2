From: "archseer" <archseer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use the new zstd compression of kernel 5.9
Date: Mon, 30 Nov 2020 08:29:22 +0000
Message-ID: <101108.c735636354@nixpkgs.nixlore.dev>
In-Reply-To: <101108@nixpkgs.nixlore.dev>
References: <101108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101108#issuecomment-735636354
X-GitHub-Login: archseer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was wondering if zstd should be made a part of stdenv. `gzip bzip2 xz zlib` are all available in stdenv on linux and with `zstd` slowly becoming more common by being available in the kernel and used by various distribution's packaging it should make sense to include it.
