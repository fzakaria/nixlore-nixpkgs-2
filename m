From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrct2: 0.3.4.1 -> 0.3.5
Date: Mon, 08 Nov 2021 14:11:24 +0000
Message-ID: <145052.rc744759771@nixpkgs.nixlore.dev>
In-Reply-To: <145052.patch.7f55e03a3eaf@nixpkgs.nixlore.dev>
References: <145052@nixpkgs.nixlore.dev> <145052.patch.7f55e03a3eaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145052#discussion_r744759771
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openrct2/default.nix b/pkgs/games/openrct2/default.nix
> @@ -5,28 +5,32 @@
> [...]
>    objects-src = fetchFromGitHub {
>      owner = "OpenRCT2";
>      repo = "objects";
>      rev = "v1.0.21";
>      sha256 = "0r2vp2y67jc1mpfl4j83sx5khvvaddx7xs26ppkigmr2d1xpxgr7";
>    };
>  
> +  # Must match TITLE_SEQUENCE_VERSION in the CMakeLists.txt file.

Can we enforce this with a short command?
