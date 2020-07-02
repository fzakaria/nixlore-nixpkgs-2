From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python-zstandard fails to install
Date: Thu, 02 Jul 2020 19:25:29 +0000
Message-ID: <92075.c653182561@nixpkgs.nixlore.dev>
In-Reply-To: <92075@nixpkgs.nixlore.dev>
References: <92075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92075#issuecomment-653182561
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`zstandard` should not install their zstd module directly in site-packages because that conflicts with the namespace of the `zstd` package. Python packages are free to do so, but its bad practice.
