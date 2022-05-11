From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vhd2vl: fix the tests
Date: Wed, 11 May 2022 17:37:02 +0000
Message-ID: <172443.rc870582749@nixpkgs.nixlore.dev>
In-Reply-To: <172443.patch.5d44c9a2223e@nixpkgs.nixlore.dev>
References: <172443@nixpkgs.nixlore.dev> <172443.patch.5d44c9a2223e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172443#discussion_r870582749
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/vhd2vl/default.nix b/pkgs/applications/science/electronics/vhd2vl/default.nix
> @@ -19,12 +19,8 @@ stdenv.mkDerivation rec {
>    };
>  
>    patches = lib.optionals (!stdenv.isAarch64) [

Did you check aarch64?
