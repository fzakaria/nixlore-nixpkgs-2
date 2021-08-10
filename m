From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex: allow use on non-x86 platforms
Date: Tue, 10 Aug 2021 17:59:07 +0000
Message-ID: <132963.rc686201418@nixpkgs.nixlore.dev>
In-Reply-To: <132963.rc684616784@nixpkgs.nixlore.dev>
References: <132963@nixpkgs.nixlore.dev> <132963.rc684616784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132963#discussion_r686201418
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix b/pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix
> @@ -23,7 +23,9 @@
>  
>  let
>    is64Bit = stdenv.hostPlatform.parsed.cpu.bits == 64;

apparently this is because it should be `stdenv.is64bit`
