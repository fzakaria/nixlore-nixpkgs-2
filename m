From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grpc: 1.47.0 -> 1.48.0
Date: Tue, 02 Aug 2022 08:55:05 +0000
Message-ID: <182157.c1202207847@nixpkgs.nixlore.dev>
In-Reply-To: <182157@nixpkgs.nixlore.dev>
References: <182157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182157#issuecomment-1202207847
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke some tests in `arrow-cpp` (and transitively relatively many package builds).  I don't know why.  https://hydra.nixos.org/build/185903212
