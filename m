From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: add support for parallel build
Date: Sun, 16 Aug 2020 22:37:04 +0000
Message-ID: <95622.c674586657@nixpkgs.nixlore.dev>
In-Reply-To: <95622@nixpkgs.nixlore.dev>
References: <95622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95622#issuecomment-674586657
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should pass `--jobs 1` if `enableParallelBuilding` is false, otherwise cargo will default to just use as many jobs as there a cpus available.
