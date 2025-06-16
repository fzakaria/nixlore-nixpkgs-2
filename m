From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild is doing something bizarre if I run it from /run/opengl-driver/lib
Date: Mon, 16 Jun 2025 03:42:05 +0000
Message-ID: <144811.c2975011020@nixpkgs.nixlore.dev>
In-Reply-To: <144811@nixpkgs.nixlore.dev>
References: <144811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144811#issuecomment-2975011020
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CC @Mic92 , this is again probably caused by #375493.

Particularly I am not sure if adding a workaround in the original issue did more harm than good, because neither the original issue from nix nor the underlying issue in `systemd-boot-builder.py` that broke user activations is fixed.
