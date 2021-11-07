From: "rafael-brandao" <rafael-brandao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pass-secret-service doesn't build
Date: Sun, 07 Nov 2021 01:55:40 +0000
Message-ID: <144745.c962538501@nixpkgs.nixlore.dev>
In-Reply-To: <144745@nixpkgs.nixlore.dev>
References: <144745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144745#issuecomment-962538501
X-GitHub-Login: rafael-brandao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know how, but I think this is somewhat a critical bug that hangs nix when building any fish shell completion derivation. At this moment I just can't build packages like megasync or exodus, because these packages have some post build hooks that install fish shell completion for them. Then, when I retry the same build command, I get that exact same error reported by DamienCassou.
