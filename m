From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gbl: init at 0.3.1
Date: Sat, 23 Apr 2022 21:36:17 +0000
Message-ID: <155001.rc857037638@nixpkgs.nixlore.dev>
In-Reply-To: <155001.patch.48bf204a5893@nixpkgs.nixlore.dev>
References: <155001@nixpkgs.nixlore.dev> <155001.patch.48bf204a5893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155001#discussion_r857037638
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/gbl/default.nix b/pkgs/tools/archivers/gbl/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    owner = "dac-gmbh";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-Xzx14fvYWTZYM9Pnowf1M3D0PTPRLwsXHUj/PJskRWw=";
> +  };
> +
> +  cargoPatches = [
> +    (fetchpatch {

It's customary to have a comment explaining what a patch does and/or why it's needed
