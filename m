From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] z3: use cmake build system
Date: Mon, 07 Feb 2022 01:01:06 +0000
Message-ID: <147853.rc800260915@nixpkgs.nixlore.dev>
In-Reply-To: <147853.patch.e85edde991e8@nixpkgs.nixlore.dev>
References: <147853@nixpkgs.nixlore.dev> <147853.patch.e85edde991e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147853#discussion_r800260915
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/z3/default.nix b/pkgs/applications/science/logic/z3/default.nix
> @@ -1,10 +1,10 @@
>  { lib
>  , stdenv
> +, cmake
>  , fetchFromGitHub
>  , python

Since https://github.com/NixOS/nixpkgs/pull/154687 this needs to be python2 or python3.
