From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang compiling assembly assumes that it is x64
Date: Wed, 25 Aug 2021 05:47:35 +0000
Message-ID: <118506.c905202052@nixpkgs.nixlore.dev>
In-Reply-To: <118506@nixpkgs.nixlore.dev>
References: <118506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118506#issuecomment-905202052
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also note that you can get a cross-compilation environment with: `pkgsCross.arm-embedded.buildPackages.clang` for that CPU.
