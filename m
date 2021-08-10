From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex: allow use on non-x86 platforms
Date: Tue, 10 Aug 2021 18:08:32 +0000
Message-ID: <132963.rc686208129@nixpkgs.nixlore.dev>
In-Reply-To: <132963.rc684616784@nixpkgs.nixlore.dev>
References: <132963@nixpkgs.nixlore.dev> <132963.rc684616784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132963#discussion_r686208129
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix b/pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix
> @@ -23,7 +23,9 @@
>  
>  let
>    is64Bit = stdenv.hostPlatform.parsed.cpu.bits == 64;

https://github.com/NixOS/nixpkgs/blob/master/lib/systems/inspect.nix
