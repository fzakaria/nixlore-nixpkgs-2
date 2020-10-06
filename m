From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcbor: unstable-2019-07-25 -> 0.8.0
Date: Tue, 06 Oct 2020 07:58:33 +0000
Message-ID: <99021.rc500078047@nixpkgs.nixlore.dev>
In-Reply-To: <99021.patch.e8ba9cd295e0@nixpkgs.nixlore.dev>
References: <99021@nixpkgs.nixlore.dev> <99021.patch.e8ba9cd295e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99021#discussion_r500078047
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcbor/default.nix b/pkgs/development/libraries/libcbor/default.nix
> @@ -1,14 +1,17 @@
> -{ stdenv, fetchFromGitHub, cmake, cmocka }:

Please don't change style; people have different preferences and unless there is a clear improvement it is just noise.

(I personally don't consider this an improvement unless the final `}:` is on a separate line as well, as that makes it easier when resolving merge conflicts.)
