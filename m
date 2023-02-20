From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-shutdown: use prebuilt shutdown ramfs derivation
Date: Mon, 20 Feb 2023 08:47:21 +0000
Message-ID: <216866.c1436560353@nixpkgs.nixlore.dev>
In-Reply-To: <216866@nixpkgs.nixlore.dev>
References: <216866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216866#issuecomment-1436560353
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure (and/or hopeful) more rust will end up in low-level system services, so having to have a rustc in the build closure is probably not too bad after all :-)

Agreed that we should probably see how we can get this to be a bit more enjoyable, and maybe have it in the binary caches for the most part.
