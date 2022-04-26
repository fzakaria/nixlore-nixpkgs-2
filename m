From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.tests.lxd.aarch64-linux fails on hydra
Date: Tue, 26 Apr 2022 10:13:11 +0000
Message-ID: <170395.c1109612257@nixpkgs.nixlore.dev>
In-Reply-To: <170395@nixpkgs.nixlore.dev>
References: <170395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170395#issuecomment-1109612257
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoopsie!

Maybe instead of keeping hard-coded URL to x86-64's Alpine [in here](https://github.com/NixOS/nixpkgs/blob/d12430a3e79a869a7b0c20d36353d621aa4fa0ec/nixos/tests/lxd.nix#L4) we could build something dynamically? (this way the test would automatically work on all architectures)

I'll try to take a look over the weekend, but feel free to take a shot at it, if you want 🙂
