From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python-zstandard fails to install
Date: Thu, 02 Jul 2020 19:27:49 +0000
Message-ID: <92075.c653183424@nixpkgs.nixlore.dev>
In-Reply-To: <92075@nixpkgs.nixlore.dev>
References: <92075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92075#issuecomment-653183424
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note in case of the `zstd` package, these are actual Python bindings to `libzstd.so`. You can see that with `ldd`.
In case of `zstandard`, it appears they vendor essentially `libzstd.so` and built it differently for themselves. Fine, but then they should install it within `zstandard/`.
