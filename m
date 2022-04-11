From: "Garmelon" <Garmelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails on Raspberry Pi 3 B
Date: Mon, 11 Apr 2022 23:32:16 +0000
Message-ID: <167181.c1095692416@nixpkgs.nixlore.dev>
In-Reply-To: <167181@nixpkgs.nixlore.dev>
References: <167181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167181#issuecomment-1095692416
X-GitHub-Login: Garmelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to remove the xsltproc patch on e387bb3a4d0d63446086abbfbe2117e80fe3522a, and I've tried to downgrade zlib to 1.2.11 on the same commit. In both cases, this forces nix to be rebuilt which is a bit too much for my raspberry.

However, I also ran a `nixos-rebuild dry-activate --upgrade` just now and it went through seemingly without any issues. Maybe you could try it again too, @mrpink76? This might just be a false alarm again though, I'll experiment a bit more tomorrow.
