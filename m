From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: aarch64-linux: gcc9 -> gcc12
Date: Sun, 26 Feb 2023 17:46:55 +0000
Message-ID: <207135.c1445418513@nixpkgs.nixlore.dev>
In-Reply-To: <207135@nixpkgs.nixlore.dev>
References: <207135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207135#issuecomment-1445418513
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This upcoming week would be nice, given the other (non-)responses I've got so far.

Perhaps you missed some description in the commit which I had linked and proposed to merge later (https://github.com/vcunat/nixpkgs/commit/7c026bae62d29600b42359b370b620602e8c498e).  I prefer to have these important bits directly in there, signed and not (just) in some discussion thread which might be harder to find or even disappear.

You don't need so complicated downloads from Hydra and adding.   I think it's much better to directly get `/nix/store` paths from cache by `nix-store --realize $path` or `nix-build $path`.  (I had thought that obvious and didn't add it into the commit message.)  Anyway, ask for whatever you're missing.
