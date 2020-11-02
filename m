From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [20.09] ghc:8.10.2Binary bootstrap for 8.8 on aarch64 (NixOS#97407) #101214
Date: Mon, 02 Nov 2020 14:49:16 +0000
Message-ID: <102477.c720517584@nixpkgs.nixlore.dev>
In-Reply-To: <102477@nixpkgs.nixlore.dev>
References: <102477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102477#issuecomment-720517584
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's empty now.   Partially thanks to many builds [being blocked](https://github.com/NixOS/nixos-org-configurations/issues/128) (including `staging-next`'s llvm and thus ghc).   So I guess it's convenient to utilize the window and binaries now, as ghc _itself_ shouldn't be blocked by that Hydra problem.

On this commit the build seems OK &ndash; on the community machine (someone's cached it there already).
