From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.geomet: 0.2.1 -> 0.3.0
Date: Wed, 11 Aug 2021 08:10:27 +0000
Message-ID: <133432.rc686600671@nixpkgs.nixlore.dev>
In-Reply-To: <133432.patch.c277b4592d05@nixpkgs.nixlore.dev>
References: <133432@nixpkgs.nixlore.dev> <133432.patch.c277b4592d05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133432#discussion_r686600671
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geomet/default.nix b/pkgs/development/python-modules/geomet/default.nix
> @@ -8,24 +8,16 @@
> [...]
>      repo = "geomet";
>      rev = version;
> -    sha256 = "0fdi26glsmrsyqk86rnsfcqw79svn2b0ikdv89pq98ihrpwhn85y";
> +    sha256 = "1lb0df78gkivsb7hy3ix0xccvcznvskip11hr5sgq5y76qnfc8p0";
>    };
>  
> -  patches = [
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
