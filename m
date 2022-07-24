From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pygobject fails to cross-compile (target: riscv64-linux) (host: x86_64-linux)
Date: Sun, 24 Jul 2022 20:29:58 +0000
Message-ID: <182735.c1193389279@nixpkgs.nixlore.dev>
In-Reply-To: <182735@nixpkgs.nixlore.dev>
References: <182735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182735#issuecomment-1193389279
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe this is because it runs tests in the build phase, but adding `doCheck = false;` to default+3.nix had no helpful effect.
