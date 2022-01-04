From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 7zz: 21.04 -> 21.07
Date: Tue, 04 Jan 2022 23:48:00 +0000
Message-ID: <153526.rc778460617@nixpkgs.nixlore.dev>
In-Reply-To: <153526.patch.950c673df0a3@nixpkgs.nixlore.dev>
References: <153526@nixpkgs.nixlore.dev> <153526.patch.950c673df0a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153526#discussion_r778460617
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/7zz/default.nix b/pkgs/tools/archivers/7zz/default.nix
> @@ -17,8 +16,6 @@ stdenv.mkDerivation rec {
>    # GCC: https://github.com/nidud/asmc/issues/8

This seems to have been solved BTW, and version 21.07 can be compiled with either `asmc` (that seems to have a working Linux version now) or `uasm`.
