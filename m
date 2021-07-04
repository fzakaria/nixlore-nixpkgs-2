From: "bezmuth" <bezmuth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] citra 2020-12-07 -> 2021-06-22
Date: Sun, 04 Jul 2021 14:52:38 +0000
Message-ID: <128541.rc663515385@nixpkgs.nixlore.dev>
In-Reply-To: <128541.rc661072292@nixpkgs.nixlore.dev>
References: <128541@nixpkgs.nixlore.dev> <128541.rc661072292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128541#discussion_r663515385
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/citra/default.nix b/pkgs/misc/emulators/citra/default.nix
> @@ -2,13 +2,13 @@
>  
>  mkDerivation {
>    pname = "citra";
> -  version = "2020-12-07";
> +  version = "2021-06-22";
>  
>    # Submodules
>    src = fetchgit {

I tried this, but the citra repo fetches submodules from other locations, and I'm not 100% sure how to get fetchFromGitHub to fetch submodules.
