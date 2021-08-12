From: "polynomialspace" <polynomialspace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plan9port: unmark as broken on darwin
Date: Thu, 12 Aug 2021 12:38:07 +0000
Message-ID: <133535.c897604483@nixpkgs.nixlore.dev>
In-Reply-To: <133535@nixpkgs.nixlore.dev>
References: <133535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133535#issuecomment-897604483
X-GitHub-Login: polynomialspace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh neat, it breaks on x86_64-darwin but not aarch64-darwin, wonder how that works.

maybe this?
https://github.com/NixOS/nixpkgs/blob/3b6c3bee9174dfe56fd0e586449457467abe7116/pkgs/top-level/darwin-packages.nix#L45-L49
