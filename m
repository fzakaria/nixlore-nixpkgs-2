From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 7zz: 21.04 -> 21.07
Date: Wed, 05 Jan 2022 01:54:38 +0000
Message-ID: <153526.rc778498490@nixpkgs.nixlore.dev>
In-Reply-To: <153526.rc778460617@nixpkgs.nixlore.dev>
References: <153526@nixpkgs.nixlore.dev> <153526.rc778460617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153526#discussion_r778498490
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/7zz/default.nix b/pkgs/tools/archivers/7zz/default.nix
> @@ -17,8 +16,6 @@ stdenv.mkDerivation rec {
>    # GCC: https://github.com/nidud/asmc/issues/8

Looks good. Are you planning on adding ascm/uasm so we can use the optimized version?
