From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Mon, 04 Mar 2024 19:04:40 +0000
Message-ID: <248547.rc1511659027@nixpkgs.nixlore.dev>
In-Reply-To: <248547.patch.99d35e593714@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev> <248547.patch.99d35e593714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#discussion_r1511659027
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix

> Now, I don't care about the Hydra cache (SLNOS patches a lot of the basic stuff, so it's useless for me anyway), hence if you want it to be the default, or you want to make a pkgsWithLdFallbackPatch a-la pkgsMusl to make it the default there, or you just want some CUDA stuff built with it by default, now the torch of figuring out which of those is the best solution and arguing for it is in your hands.

Thanks @oxij, I think this quite reasonable
