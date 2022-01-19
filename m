From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] XMonad: enable configured recompile
Date: Wed, 19 Jan 2022 09:19:53 +0000
Message-ID: <155478.c1016237451@nixpkgs.nixlore.dev>
In-Reply-To: <155478@nixpkgs.nixlore.dev>
References: <155478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155478#issuecomment-1016237451
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess you can just extend https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/xmonad.nix to have the new option enabled and create a xmonad.hs in the correct location, recompile it and check if the new version was compiled/applied
